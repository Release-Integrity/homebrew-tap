# Written by scripts/formula.sh for v0.1.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.1.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "e7ef4d14afbc82931852b534d72dfbee2210f4076148e4a22b1f892fadf89321"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.1.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "62d0b1ff97341ff3e093ae8b86faa008cf8e1ba8720978a14b1432dd389171b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.1.0/release-integrity_linux_arm64.tar.gz"
      sha256 "0c119d813f98ac4a466e57abab9c4d9f68bc70b8ea16dddba32c5898997b4938"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.1.0/release-integrity_linux_amd64.tar.gz"
      sha256 "e44db62403c255cc1e33585c2ba82c5ad2beb61c5e1183cf12f46e86ea7d5974"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
