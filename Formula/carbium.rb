class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.1.5"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.5/carbium-darwin-arm64"
      sha256 "26cb28f2f9dc77145f5f39fe279e934fd6d877f8115cd1006b7dc11107cf6df8"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.5/carbium-darwin-x64"
      sha256 "39dc5cb5faa92d0a539579dabc0e5d8ebd55694afedbdc15dda21b7e3f401d9c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.5/carbium-linux-arm64"
      sha256 "6596341595aaff4ecb1d09d36280f2a470e4a9d4c4473dda46e6d62200defa82"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.5/carbium-linux-x64"
      sha256 "c138d7723cb0fdde319ffae9a3b84358e2642957a869e7fe6143558eca043c32"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
