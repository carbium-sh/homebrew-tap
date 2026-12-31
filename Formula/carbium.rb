class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.18"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.18/carbium-darwin-arm64"
      sha256 "f37800e4cc2a86ea6f0a916c5550c1616adf7520b021ad40e4f1eaa299f3a403"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.18/carbium-darwin-x64"
      sha256 "1a0e7107dfb36746987dd14c161ee53a930ca5f0417bf2dc7f6282d7ba4a1a27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.18/carbium-linux-arm64"
      sha256 "b1efd8fe1cbe8bdefc306c724fa4f70a1943f17e113d701884da6318a5dc2773"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.18/carbium-linux-x64"
      sha256 "1039b333016fc0b0c3264e99be8ddf8e218e0bf951ef31e657ceb205ba5d0b43"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
