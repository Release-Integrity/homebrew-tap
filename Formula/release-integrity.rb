# Written by scripts/formula.sh for v0.7.1. Don't edit it by hand.
class ReleaseIntegrity < Formula
  desc "Read-only audit of who can merge, publish and deploy"
  homepage "https://releaseintegrity.com"
  version "0.7.1"

  on_macos do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.1/release-integrity_darwin_arm64.tar.gz"
      sha256 "f817bb80d00fc8b76dc6bf9c106f4c767553b92b10d9a4e3253db00cad5b66ac"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.1/release-integrity_darwin_amd64.tar.gz"
      sha256 "3d3ce6cb4de97bb63257b8536bc28fee0c7d086b5df49d2fb32b3de375bddd98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.1/release-integrity_linux_arm64.tar.gz"
      sha256 "4d0f68f5bdc207f2f97d8ab0bff9a2bc6e44936b8c35fd72937aee4ce4034dae"
    end
    on_intel do
      url "https://github.com/release-integrity/homebrew-tap/releases/download/v0.7.1/release-integrity_linux_amd64.tar.gz"
      sha256 "291910628410af97123c3cc7417c59760c1a87b122ad61f4018c65c3fc86ad85"
    end
  end

  def install
    bin.install "release-integrity"
  end

  test do
    assert_match "release-integrity v#{version}", shell_output("#{bin}/release-integrity version")
  end
end
