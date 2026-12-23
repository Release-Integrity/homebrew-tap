#!/usr/bin/env bash
# Check a formula is exactly what scripts/formula.sh writes for archives this repo's release
# workflow built. Every archive in the release the formula names must verify against release.yml on
# main, and the formula must match formula.sh's output for their checksums byte for byte. So its
# URLs, checksums and install steps all come from the gated release, whoever edited the file.
#
#   scripts/check-formula.sh FORMULA [REPO]
#
# REPO defaults to Release-Integrity/homebrew-tap, capitals included: --signer-workflow is
# case-sensitive. Needs gh, logged in or with GH_TOKEN. FORMULA is read as data, never run.
set -euo pipefail
export GH_PAGER=cat GIT_PAGER=cat

formula=$1
repo=${2:-Release-Integrity/homebrew-tap}
here=$(cd "$(dirname "$0")" && pwd)
version=$(awk '$1 == "version" { gsub(/"/, "", $2); print $2; exit }' "$formula")
if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]]; then
  echo "No version like 1.2.3 in $formula" >&2
  exit 1
fi
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

gh release download "v$version" --repo "$repo" --pattern 'release-integrity_*.tar.gz' --dir "$work"
for f in "$work"/*.tar.gz; do
  if ! gh attestation verify "$f" --repo "$repo" --signer-workflow "$repo/.github/workflows/release.yml" \
    --source-ref refs/heads/main >/dev/null; then
    echo "$(basename "$f") in v$version doesn't verify against $repo's release.yml on main" >&2
    exit 1
  fi
  echo "Verified $(basename "$f") in v$version"
done

sum=sha256sum
command -v sha256sum >/dev/null || sum="shasum -a 256"
(cd "$work" && $sum ./*.tar.gz | sed 's#  \./#  #' > checksums.txt)
"$here/formula.sh" "v$version" "$work/checksums.txt" > "$work/expected.rb"
if cmp -s "$work/expected.rb" "$formula"; then
  echo "$formula is what formula.sh writes for v$version's attested archives"
  exit 0
fi
echo "$formula isn't what formula.sh writes for v$version's attested archives:" >&2
# The diff quotes the formula, which anyone can write, so Actions mustn't read it as commands.
stop=""
if [[ -n ${GITHUB_ACTIONS:-} ]]; then
  stop=$(od -An -N16 -tx1 /dev/urandom | tr -d ' \n')
  echo "::stop-commands::$stop"
fi
diff -u "$work/expected.rb" "$formula" >&2 || true
[[ -z $stop ]] || echo "::$stop::"
exit 1
