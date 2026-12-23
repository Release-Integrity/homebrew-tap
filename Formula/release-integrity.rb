# Written by scripts/formula.sh for v0.7.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "4ff27d6047dd9ff11739c5dc1b56d4628d0ef8e7841a8d18b6547692802b645e"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "45cc9402b4dc88a6ad970095f81de61e6340f6e8a25f750747c2787abbc4ae5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.0/release-integrity_linux_arm64.tar.gz"
      sha256 "1a37b7d7b3ee025c1878b2559d6ea9788c360d02d6472fc6cdbc7f2720f7b2d7"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.0/release-integrity_linux_amd64.tar.gz"
      sha256 "f366b543bb39dc5be76704b8a247bdeab0e462ac285ff53722d6b1484a82ff02"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
