# Written by scripts/formula.sh for v0.8.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.8.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "c50110871a08a2216cfeb8214a7f8cdf683942b8af279f72f48c1acb61d65152"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.8.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "bda5435d78be245bf9b30652ee4dcc15b4193b33a11c1ce36d2b640a27b25303"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.8.0/release-integrity_linux_arm64.tar.gz"
      sha256 "4b08181036bc8bb65678f64d36b7e10d9982b63a65a903d6190b8520da272843"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.8.0/release-integrity_linux_amd64.tar.gz"
      sha256 "fb2c085262c479683c81cd72aa0bda01753eefdb0be4f1b73d00a1b98e2981f9"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
