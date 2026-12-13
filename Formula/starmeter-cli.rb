class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.62"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.62/starmeter-6.0.62-macos-cli.tar.gz"
    sha256 "e16de236e3c48ddf1121f891c67fa7287a5f747714cf93040b7c73b71cf80bee"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.62/starmeter-6.0.62-linux-x64-cli.tar.gz"
      sha256 "b88f0aaa8c234ca89958cfe14329cb43b410f7caee7feedb6affacd9d7ab59f7"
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
