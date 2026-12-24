class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.6"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.6/carbium-darwin-arm64"
      sha256 "5538dc1fcb4ded5e39d6605aae5e5c99f778b428c493a0f3648e427495e28852"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.6/carbium-darwin-x64"
      sha256 "727e8c9d00099f9e5788fb74c900db29722ce9f52051bbab9a761364d82a13f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.6/carbium-linux-arm64"
      sha256 "0d6890456a2ac15628a06e799110da0178f3f47b886bfca1a6a308b10c3a3fb1"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.6/carbium-linux-x64"
      sha256 "b46ea64df2e9b519b4e1d588a5a0731c05c4da65860ff6ae26b78003875caabd"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
