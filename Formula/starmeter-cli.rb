class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.63"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.63/starmeter-6.0.63-macos-cli.tar.gz"
    sha256 "034427426bb4cf9d0a281826db3f18be80e07fa5fc60ee045934c2517eb2e7b2"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.63/starmeter-6.0.63-linux-x64-cli.tar.gz"
      sha256 "0696865ac72b54da05480431b4b89e5af9163dafcfe6465d26a98ad5f7e479a9"
    end
  end

  def install
    libexec.install "starmeter", "lib"
    bin.install_symlink libexec/"starmeter"
  end

  test do
    assert_match "starmeter #{version}", shell_output("#{bin}/starmeter --version")
  end
end
