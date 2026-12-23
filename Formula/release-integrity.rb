# Written by scripts/formula.sh for v0.6.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.6.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "d97793a0613823335919185bcbcd3954a6fdce4debc1db46c23c27a4302ece3f"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.6.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "0976a65b1f16244eb08d02cab125e7a62216fe6c6233c962f23627d0b57e1661"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.6.0/release-integrity_linux_arm64.tar.gz"
      sha256 "234ac015d174ab1e3f7b8cba614e604af228ba8acbe526e2493fe2025e3a946d"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.6.0/release-integrity_linux_amd64.tar.gz"
      sha256 "48de56d04c655d614e1673fedc41f9cd8479e0099c5757e9e7530684dad6cd8a"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
