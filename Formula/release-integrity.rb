# Written by scripts/formula.sh for v0.4.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "2bceca29940f5f2bb3f9f5b3aff46af165952c4fe2130705d5c4e2dcc14569a0"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "43af8b40fa47f34e0b79aba2ddccc2d99f5e1ad47fd6f9f3dd88a6e15c83cc89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.0/release-integrity_linux_arm64.tar.gz"
      sha256 "1cc9b6004e579e9c0d03188ec777cb8a33c9a993863307200a1666d0790b133a"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.0/release-integrity_linux_amd64.tar.gz"
      sha256 "9b2f4394d6355fe49d0b0fa896c5d82a2f05e24e9aef9803209b8a51ef260608"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
