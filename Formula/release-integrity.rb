# Written by scripts/formula.sh for v0.4.2. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.4.2"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.2/release-integrity_darwin_arm64.tar.gz"
      sha256 "59382a44b74843c1a74f612995ffb55d39f7a6fb68fbc7a5e1c3378cec6ccaa2"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.2/release-integrity_darwin_amd64.tar.gz"
      sha256 "59ebad37ee9d1f952e76844be20f4ad0e3f096649396d246daae1b9096f9f1cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.2/release-integrity_linux_arm64.tar.gz"
      sha256 "f04ea055d3f5de9acb6b2e99119993b0200a654576cc0a10f69023135145b59a"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.2/release-integrity_linux_amd64.tar.gz"
      sha256 "2b29e16f669eca8a50f8a7774e3eddca15b529b2f836968a1b5dae5e68d88f03"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
