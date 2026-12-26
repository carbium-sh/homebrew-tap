class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.7"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.7/carbium-darwin-arm64"
      sha256 "afc243b87a92717b5be19a239042ed129655b32c9185ba24eb5bfedf45315382"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.7/carbium-darwin-x64"
      sha256 "f2cf32f4d3f339f470684cea9e48d24a4e477acf87a843e695b3d2e63a0c451e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.7/carbium-linux-arm64"
      sha256 "f5eb42e65f5c2df602e5ac24e849f26f55e35cc4970cd25d829757da75bfc05f"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.7/carbium-linux-x64"
      sha256 "cff0a201953aadd2fa1053cfa009c5b2eed452258352b50b685f8b17a1547400"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
