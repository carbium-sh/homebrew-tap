class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.12"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.12/carbium-darwin-arm64"
      sha256 "32983c0ad875d546bd33b7875355206f14b58586459431407a86888507e407ad"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.12/carbium-darwin-x64"
      sha256 "efa97c7e32cc114d70619ec04abcc486178b601fdff8c0b43d3650d975067e21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.12/carbium-linux-arm64"
      sha256 "8846331c362fda1c9b6e877b4ef9f8e54c1b62494586ec30bff73607be204688"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.12/carbium-linux-x64"
      sha256 "4458c093cd11211a4f9281d636b3f88c62602568cd10ca348189e55d4c442a69"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
