#!/usr/bin/env bash
# Print the Homebrew formula for a release from the checksums.txt its build wrote.
#
#   scripts/formula.sh v0.1.0 dist/checksums.txt > Formula/release-integrity.rb
set -euo pipefail

version=$1
sums=$2
base="https://github.com/release-integrity/homebrew-tap/releases/download/$version"
sha() {
  local s
  s=$(awk -v f="release-integrity_$1.tar.gz" '$2 == f {print $1}' "$sums")
  if [[ ! $s =~ ^[0-9a-f]{64}$ ]]; then
    echo "no checksum for $1 in $sums" >&2
    exit 1
  fi
  echo "$s"
}
darwin_arm64=$(sha darwin_arm64)
darwin_amd64=$(sha darwin_amd64)
linux_arm64=$(sha linux_arm64)
linux_amd64=$(sha linux_amd64)

cat <<EOF
# Written by scripts/formula.sh for $version. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "${version#v}"

  on_macos do
    on_arm do
      url "$base/release-integrity_darwin_arm64.tar.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$base/release-integrity_darwin_amd64.tar.gz"
      sha256 "$darwin_amd64"
    end
  end

  on_linux do
    on_arm do
      url "$base/release-integrity_linux_arm64.tar.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$base/release-integrity_linux_amd64.tar.gz"
      sha256 "$linux_amd64"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
EOF
