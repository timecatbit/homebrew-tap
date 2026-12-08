class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.48"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.48/starmeter-6.0.48-macos-cli.tar.gz"
    sha256 "736de15883025606ef8385c53815fff0d39739436bd503d110f54fa14c036be0"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.48/starmeter-6.0.48-linux-x64-cli.tar.gz"
      sha256 "631e7a8f91fd1a71f39df606b145450b0f429921f590df9a36af7dc918aae828"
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
