# Written by scripts/formula.sh for v0.5.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.5.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "6e5172e2b66368cf6c1966b215f842a72b3ec58bbc681e770eeedf50f1ca7e13"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.5.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "d8b1ad57158aafee1a5c9a496fac2e4e8dea5fb623308357a079ca9887571d4f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.5.0/release-integrity_linux_arm64.tar.gz"
      sha256 "651c1f477274f0c8b17871056da34c9ac5e7c96e0eb044899107a41259b237eb"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.5.0/release-integrity_linux_amd64.tar.gz"
      sha256 "9574100c2c5a501e77c82224af634f882c06d5626fe030b0134e1ee5a6478d9a"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
