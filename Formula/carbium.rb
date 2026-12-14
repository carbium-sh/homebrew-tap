class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.2"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.2/carbium-darwin-arm64"
      sha256 "35d18c2429b153c11d89ad8c21de45ae9f0ae815a604bcfe65d6324658699f27"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.2/carbium-darwin-x64"
      sha256 "5c87e20c3ef6d4bcd53774398044f74eacda7d12005ac139e75eab467ed080b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.2/carbium-linux-arm64"
      sha256 "a0c5ab509dd98713c39873cc5925724835fd1ebe8ea42f914421c130b4262e98"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.2/carbium-linux-x64"
      sha256 "3a4c32b3d7cb95553bdfd62b46b405a845d2d38b8157d4afe5298bd369ecaecc"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
