# Written by scripts/formula.sh for v0.4.1. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.4.1"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.1/release-integrity_darwin_arm64.tar.gz"
      sha256 "fff3386da361aa06a685c05909cfbb5902c950953d011f00627b4346ed26e636"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.1/release-integrity_darwin_amd64.tar.gz"
      sha256 "e0e96c85a20b7877ae2e39b8fae5a3c54f9c411f6e68b7b781ac5c78a4a9fdaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.1/release-integrity_linux_arm64.tar.gz"
      sha256 "d2f98d2e9d15b1257990321986ee3add1e2b818d79764a1d08220a410606e624"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.4.1/release-integrity_linux_amd64.tar.gz"
      sha256 "b901f92d3c9b426b6eeedaf1b277fbaeff83d60e8a31d1131561cad622525cf3"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
