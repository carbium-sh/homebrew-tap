class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.1.4"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.4/carbium-darwin-arm64"
      sha256 "63b2795a0cdc64b4fdf129bbf42b07ee3fb324157c423e0f9c3d2095d024c0ce"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.4/carbium-darwin-x64"
      sha256 "fb65a3284dda1fdd0cdb88f6abe8d9ba57fbb9f60cff39bf5374c9a7f2eb6f37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.4/carbium-linux-arm64"
      sha256 "9c77c801101514ef71c87beb4dec33a47fd3086410e1e5bdad31cdb089d15428"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.1.4/carbium-linux-x64"
      sha256 "2c650cdbca3e505e2412253c30a4b5fa97b4abbf7736bd07516e4d28cc42edaf"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
