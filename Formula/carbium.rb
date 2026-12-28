class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.14"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.14/carbium-darwin-arm64"
      sha256 "40f6c8627e8304ddcf4fa9c856d8e62aa5a22804e4e63a2dfc107fabfbd0758a"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.14/carbium-darwin-x64"
      sha256 "09afd50e72ca20f8b78de6e61ed763fc5750b02dd540c84ba2eef01c70f875e7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.14/carbium-linux-arm64"
      sha256 "d2d5c1ea1243c03fe16d7a4e969fd2496f9d8450b47cc3e80c354108f76ac16e"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.14/carbium-linux-x64"
      sha256 "15f10b4df961f1489ef8abcb6f0d208a7bfb28326e2e138b8ef0d67568191726"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
