class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.10"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.10/carbium-darwin-arm64"
      sha256 "b9b200e147ee2b527d238d98dc65e1c1c084afae7528ffee45d8c4f4500d6034"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.10/carbium-darwin-x64"
      sha256 "6ea39ccd1baac745c87f297842c49ed8cd1772f014d43b1061eb2f43f2762b89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.10/carbium-linux-arm64"
      sha256 "03f958058f7e21ef9eff91071f23f9d68f8e6c545fb6b0bb4623ff3f5f7c42ee"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.10/carbium-linux-x64"
      sha256 "6288af13131b726100c39667dc71b83d175948f888eaf3af4462153adf677219"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
