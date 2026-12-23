# Written by scripts/formula.sh for v0.4.3. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.4.3"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.3/release-integrity_darwin_arm64.tar.gz"
      sha256 "0befb06b1229f3e7f55ec505fd0176aa06432e2661ccacd6fc3ea7f8aec7c255"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.3/release-integrity_darwin_amd64.tar.gz"
      sha256 "5ef559ec365b65d586914bc8c514b69dfd00dce3248b0c77d6bf20bce7b2a329"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.3/release-integrity_linux_arm64.tar.gz"
      sha256 "5683c4dc64f8270d5cbe89f43a4eb65f64e6188b842f6902b24d41af1cbdbd38"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.3/release-integrity_linux_amd64.tar.gz"
      sha256 "1b3635bb0234027cfc790590a3bed787777e9ceb31a0f1d27c55d6dba4bc6a7c"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
