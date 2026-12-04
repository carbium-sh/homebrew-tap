class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.1.6"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.6/carbium-darwin-arm64"
      sha256 "7422b163a25d8f8cd998aa070a5621c75608d459e3d8eecd6959065cc72e6d20"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.6/carbium-darwin-x64"
      sha256 "a582fa59a4a2243428493a6454ad02eb87c8a85aefbe9699e59ea30a7f7d6d2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.6/carbium-linux-arm64"
      sha256 "5d6ab87faa5a78c251e3d6c9e4c1e662252d1b0c8b1a1ae2481eadef94698ef9"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.6/carbium-linux-x64"
      sha256 "e912d955b33fd5bd7ebae8d9c1ffe035d61e0f9ac76ad9df508ced1db0722ec5"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
