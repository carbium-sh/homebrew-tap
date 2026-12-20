class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.3"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.3/carbium-darwin-arm64"
      sha256 "9bb0265e2ae5d06f6bc6a00e517f864246fbda5d99d5bacc9664cc45018f299d"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.3/carbium-darwin-x64"
      sha256 "da0f7be8de482b43ec958f461e315aca4c2ca43dc0cf1cb30dc28527a4921245"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.3/carbium-linux-arm64"
      sha256 "e77c8a3909ca05ab7fd6cf8199ffd96694439deed5a66fa8f653964ecedac25e"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.3/carbium-linux-x64"
      sha256 "4f06bf2ece2c485db423dd6469568985910e2683b84412c0ad32768bca30b731"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
