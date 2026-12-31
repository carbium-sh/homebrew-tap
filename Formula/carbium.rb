class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.19"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.19/carbium-darwin-arm64"
      sha256 "4f2c519f6baf750a821e6eb8cdf09ed0cd7941464017d5bc58913f83f337edad"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.19/carbium-darwin-x64"
      sha256 "5577b0026494ab4e20c08764312ad82beedebd6982c5a65e79edd88f8cac39a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.19/carbium-linux-arm64"
      sha256 "571439b43a2e86661782c76a1867c46cd448ecf98eeb086167febc380bec5bf7"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.19/carbium-linux-x64"
      sha256 "90ce72eb2419a683c961ea5d6d71931d90c4674537c4004d0f17bdac2d475fba"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
