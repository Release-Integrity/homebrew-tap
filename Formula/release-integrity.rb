# Written by scripts/formula.sh for v0.9.0. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.9.0/release-integrity_darwin_arm64.tar.gz"
      sha256 "007c6a46c5f4ce11ed6e523620c915523298d0305ec9b2da8fa279423bbf6f3b"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.9.0/release-integrity_darwin_amd64.tar.gz"
      sha256 "304dadefb4c7f070d489804ef31363121a8ee1bf105771d1aa9e8e86984370b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.9.0/release-integrity_linux_arm64.tar.gz"
      sha256 "fc0011f2256a4717ee5219b73c6d9a938421369ff94d3d20cb9af5784f56637b"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.9.0/release-integrity_linux_amd64.tar.gz"
      sha256 "66dc99b8b6b85771f56fa2cf70fd61649fa16195cd9ba3ba1ef05b4f3fe3324a"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
