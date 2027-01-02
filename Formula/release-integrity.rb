# Written by scripts/formula.sh for v0.10.1. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.10.1"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.1/release-integrity_darwin_arm64.tar.gz"
      sha256 "5832fa6f1d1b1bdcf23d0be113fa28b93cab45a83749a0e905a2499492df013b"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.1/release-integrity_darwin_amd64.tar.gz"
      sha256 "33eb6c3ab70f1af040bbb37f525c662feb58ea18f876676dfb1db8c212a80bae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.1/release-integrity_linux_arm64.tar.gz"
      sha256 "414b29f74cfafac0d0c81d5002c2254822c8f64cdce2e396b070cae90e82917e"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.1/release-integrity_linux_amd64.tar.gz"
      sha256 "8349df16098c5a8bf245a45ef259b3d0fed2fe625232dd56bcb964c4b9eafe8c"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
