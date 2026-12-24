class Carbium < Formula
  desc "Command-line tool for Carbium's Solana RPC, DAS, swap, DCA and token services"
  homepage "https://github.com/carbium-sh/carbium-js/tree/main/packages/cli#readme"
  version "0.2.4"
  license "MIT"

  livecheck do
    url :stable
    regex(/^cli-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.4/carbium-darwin-arm64"
      sha256 "b0ea0bca2f976a49189604513259c274ad00fab128d704feffd904130725d760"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.4/carbium-darwin-x64"
      sha256 "628492b13ee6ae9146f662c9ec150de4c5838fd4200be30319de4fd46766cf16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.4/carbium-linux-arm64"
      sha256 "f81d1738d21f03117efc78170263f8cd0950bf39e8a033d36d2b8668dcbd6932"
    end
    on_intel do
      url "https://github.com/carbium-sh/carbium-js/releases/download/cli-v0.2.4/carbium-linux-x64"
      sha256 "19a0d1c8ab3cc0e45d1afd5aaf45995ffce6a61cdb65790fedb9a44ec56916f4"
    end
  end

  def install
    bin.install Dir["carbium-*"].fetch(0) => "carbium"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/carbium --version").strip
  end
end
