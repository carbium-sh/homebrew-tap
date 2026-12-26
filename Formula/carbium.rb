class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.8"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.8/carbium-darwin-arm64"
      sha256 "baf40732cc4647677e1c2d516517459eae97cdc6592e132c153cd36190097ff7"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.8/carbium-darwin-x64"
      sha256 "2c8a0cb749a9ba4f57ed2097a3bde01f8cecfba554f9f06310a098de86c8fc23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.8/carbium-linux-arm64"
      sha256 "418f0b311f2ea26ae46014d3b348df19407088b5b54f9eb584bed3556063925e"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.8/carbium-linux-x64"
      sha256 "7eea3118ac219dbc5ce598fe296386fe8f81929c133d95f53bf35b6c59ec7c0a"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
