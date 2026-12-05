class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.1.7"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.7/carbium-darwin-arm64"
      sha256 "f0c92f1193cffc059793f0a6ffc781e48cf633192023b20a32b4fa49514ad599"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.7/carbium-darwin-x64"
      sha256 "3178a920b3a1caad5093b4f4113f84a5a2842a00e9ecd76f622c965dbff81abd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.7/carbium-linux-arm64"
      sha256 "e4c742bd8604a7894a9bed192d3c98037ea0e79365f223ff6f32d175ade4ba51"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.7/carbium-linux-x64"
      sha256 "7aa987cfa1b5b8e06ab4803e7e0400b88ce85c67e785d4a27da4cf99dd9fd25f"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
