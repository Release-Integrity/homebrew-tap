#!/usr/bin/env bash
# Build the CLI for each platform, package it, and write checksums, release notes and the formula.
#
#   VERSION=v0.1.0 scripts/build.sh SOURCE_DIR OUT_DIR
#
# SOURCE_DIR is a checkout of release-integrity/release-integrity at the VERSION tag.
set -euo pipefail
export GH_PAGER=cat GIT_PAGER=cat

src=$1
out=$2
if [[ ! ${VERSION:-} =~ ^v[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.]+)?$ ]]; then
  echo "VERSION must look like v1.2.3, got '${VERSION:-}'" >&2
  exit 2
fi
here=$(cd "$(dirname "$0")" && pwd)
mkdir -p "$out"
out=$(cd "$out" && pwd)
commit=$(git -C "$src" rev-parse HEAD)
# Asked in the source dir: its go.mod can switch the toolchain.
gover=$(cd "$src" && go env GOVERSION)
echo "Building $VERSION at $commit with $gover"

for target in darwin/arm64 darwin/amd64 linux/arm64 linux/amd64 windows/amd64; do
  os=${target%/*}
  arch=${target#*/}
  bin=release-integrity
  [[ $os == windows ]] && bin=release-integrity.exe
  stage=$(mktemp -d)
  (cd "$src" && CGO_ENABLED=0 GOOS=$os GOARCH=$arch go build -trimpath \
    -ldflags "-s -w -X main.version=$VERSION" -o "$stage/$bin" ./cmd/release-integrity)
  name="release-integrity_${os}_${arch}"
  if [[ $os == windows ]]; then
    (cd "$stage" && zip -q -X "$out/$name.zip" "$bin")
  else
    tar -C "$stage" -czf "$out/$name.tar.gz" "$bin"
  fi
  rm -rf "$stage"
done

sum=sha256sum
command -v sha256sum >/dev/null || sum="shasum -a 256"
(cd "$out" && $sum ./*.tar.gz ./*.zip | sed 's#  \./#  #' > checksums.txt)
"$here/formula.sh" "$VERSION" "$out/checksums.txt" > "$out/release-integrity.rb"

cat > "$out/notes.md" <<EOF
Built from release-integrity/release-integrity at \`$commit\` with $gover by this repo's release workflow.

Check an archive before you run it:

    gh attestation verify release-integrity_darwin_arm64.tar.gz --repo release-integrity/homebrew-tap \\
      --signer-workflow Release-Integrity/homebrew-tap/.github/workflows/release.yml \\
      --source-ref refs/heads/main
EOF
