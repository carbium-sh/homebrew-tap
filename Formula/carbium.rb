class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.15"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.15/carbium-darwin-arm64"
      sha256 "d50c627e249527eb88002244f0a1c87253358c845abc4f0f4be63865876fc9ab"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.15/carbium-darwin-x64"
      sha256 "355b21175a5c107e0d4a0acf1c4f727c6d688a87f99e3015d57d72c2dd057416"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.15/carbium-linux-arm64"
      sha256 "041096cb36609e146f8bc2bef7f17f949b451b6f27c220c51777d9cedb3e6294"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.15/carbium-linux-x64"
      sha256 "98fd95fb2e9b2bb1ebafe7477189cfd3552bac36f074820a6d61e706ef0330da"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
