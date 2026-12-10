class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.0/carbium-darwin-arm64"
      sha256 "71bdfc84e2dec87ad2aca7f05081f81ef994aebd3fa2e586958fc47507be16d3"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.0/carbium-darwin-x64"
      sha256 "c8f6fc30544c55a760b193ae8a1770659ad4410ae8d7ebff218ee7c42f7a3c66"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.0/carbium-linux-arm64"
      sha256 "78799656a32be0cf49f85c1e9c73e6e8759142049ce746b4c21c6dafc234eb81"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.0/carbium-linux-x64"
      sha256 "f386eace8fbbe4fbf2943a9057cd65ddf6fac09d253ae6d4f6cd749dfc199ce0"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
