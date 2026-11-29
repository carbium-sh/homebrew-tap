class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.1.3"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.3/carbium-darwin-arm64"
      sha256 "0084c242d3f06f3d36ebf12b7068b02d24d681ffdfd79e529bc099fc13113dd5"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.3/carbium-darwin-x64"
      sha256 "bc9f435f74f1123284fad7d19dfc6bcbd3986b243495af0d7442373b6f6ba3d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.3/carbium-linux-arm64"
      sha256 "1d2bc826742aeba1b203849c86ee03851e220eaa9fa562c6e5add4bdbd2671ec"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.3/carbium-linux-x64"
      sha256 "b0e5f905a09e6d9b1d6277559e63c70d1a578cce2280af83241dcc59f4e85b59"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
