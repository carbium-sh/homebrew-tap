class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.16"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.16/carbium-darwin-arm64"
      sha256 "1cac0232a7bbf5d3b9143b6f671879d7ae429579a25f1a64898b7e852db405cb"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.16/carbium-darwin-x64"
      sha256 "acf45bf0b9a24b8a34e7e469eb97f902722a86e4a7772007e7333a50c13a8942"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.16/carbium-linux-arm64"
      sha256 "d10e719bb0c97bebb56ba68ab6bf7df851c2d50687450a84dd688e734c801c99"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.16/carbium-linux-x64"
      sha256 "1bd394a9f843545ee92975c0113080395dbd539c70b23a3c267eccd6b6b5939a"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
