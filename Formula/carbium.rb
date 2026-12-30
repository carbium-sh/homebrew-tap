class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.17"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.17/carbium-darwin-arm64"
      sha256 "bfe9f3e67a059e333f56bc4869bdcffedb4f0ca54be70100ebbdcdf07ae39659"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.17/carbium-darwin-x64"
      sha256 "f2d96b54dec5b8ea385930aa80826fa19676483ec51e65be0650ad1faa1e2c23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.17/carbium-linux-arm64"
      sha256 "beafe6e7353713c7538b6bf56a8672266c4b35d9024567d1847edd77333fdad8"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.17/carbium-linux-x64"
      sha256 "efd53fee5ba82bdb1a339fe4b91b34569e1c67bc918b04865349d9963a978161"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
