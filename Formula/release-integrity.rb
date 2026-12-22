# Written by scripts/formula.sh for v0.2.1. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.1/release-integrity_darwin_arm64.tar.gz"
      sha256 "015465bf0fcb047dbc5f55f4fd92674eb54459cd0220ae4543d5c97ae52daa25"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.1/release-integrity_darwin_amd64.tar.gz"
      sha256 "91f73f28bb1224b8e1b93ba3bfa95d9ed2a6e7ae7b98e28d1575dd87678b58ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.1/release-integrity_linux_arm64.tar.gz"
      sha256 "47e7324cd6c50b0548920e382c2512b8c0294ad3d7a643428d3bcdb0829e17d0"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.1/release-integrity_linux_amd64.tar.gz"
      sha256 "577240a7d0fc3fac17ae93dfd72ba06a6a235e01af98d3b704c89a96d96e2cef"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
