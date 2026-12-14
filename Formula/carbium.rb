class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.1/carbium-darwin-arm64"
      sha256 "37043b3f212180bc1c031ce9f5729ac2f77004f16c247954b23a4ed8d3a3fe62"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.1/carbium-darwin-x64"
      sha256 "8a7e438ebb4a65434cee4d8309844065d07ca6f7b120c6fdc67ed71b45049c2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.1/carbium-linux-arm64"
      sha256 "3b4f36eb6a9363a0f6dae9fb6dec08c84f71ba63951c7deace3ce6ffd4ef7299"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.1/carbium-linux-x64"
      sha256 "ce2d3c5eafbcc189b41e3bd9d983ce8e44441b96a7b935cab8ffb463d4939def"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
