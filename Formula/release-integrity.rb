# Written by scripts/formula.sh for v0.2.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "9dbeb16ba37802bff6ded85524346405d8b5a40378e4fdc31231215ab504b052"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "dd5077fded28c0654308b456c19db16a666a3b23dca9ee5818badce6779d5ee9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.0/release-integrity_linux_arm64.tar.gz"
      sha256 "39087f11d7f5c9cf9d93a2f54456f3f904553732002d48912dadce3513d377fa"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.2.0/release-integrity_linux_amd64.tar.gz"
      sha256 "422d02bfe6ba4d954aed32aacd77b51825d8f36e0ad83b0a6a001020bd512825"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
