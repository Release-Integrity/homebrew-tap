# Written by scripts/formula.sh for v0.10.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "502f9ac2658b3b1e3bf25f0e5170facbe706d9edba45e41e592fa7f9695bceb2"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "286f20297b240eff5b553c9ac5aab56cda0c8deb2d1d1310003b67c984381261"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.0/release-integrity_linux_arm64.tar.gz"
      sha256 "1c833ab26b425e4b1225c983745ad9f96d8d7ee828d2af38a05b08952c357ca0"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.10.0/release-integrity_linux_amd64.tar.gz"
      sha256 "31cf20970b689569b1aef4039869d3dbf60bf84bde1653238af31aa23760ec4a"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
