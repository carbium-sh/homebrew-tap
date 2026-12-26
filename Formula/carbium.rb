class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.9"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.9/carbium-darwin-arm64"
      sha256 "47035844174f2f22fc621a7a709bef4837a23d487f6996bff2e1a31201454883"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.9/carbium-darwin-x64"
      sha256 "68ac3b7cd8f18c73e0a66e53b3d569cce56294efb06981ee555b00da3c5a9455"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.9/carbium-linux-arm64"
      sha256 "0996d73adbda2f8807b0171eb0749fa200d5c5c0423b62dbe6bffb8c66037dec"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.9/carbium-linux-x64"
      sha256 "4ca5e7d24258358d0bd3ef18adff751e3e94c89712246857f2d0bb223f0719a1"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
