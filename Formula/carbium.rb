class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.11"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.11/carbium-darwin-arm64"
      sha256 "2e5c4365dc9139f401665f8da6f21d3ef097670946c2904ce78312ed8e58d7ff"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.11/carbium-darwin-x64"
      sha256 "fb53bdf63be99f038a0fd24f905e99738fe98483a7e0f75e306f56c7b9e5b9a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.11/carbium-linux-arm64"
      sha256 "42e7eab192db934266d21bbbe4226cd0cfaff097dc36234b3f4d2866b0acc096"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.11/carbium-linux-x64"
      sha256 "8b01a3f17e018eb82ca70c8c82553c57d7cfb616b6ee987a39bab182ef5028e1"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
