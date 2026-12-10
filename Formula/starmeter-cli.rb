class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.59"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.59/starmeter-6.0.59-macos-cli.tar.gz"
    sha256 "7b79f8da8a89dffc0b9ba0ce65a63f80581f01bda1586264ef624e57d3b9d2fb"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.59/starmeter-6.0.59-linux-x64-cli.tar.gz"
      sha256 "a393ae244ace7ffadf7f5c983c9784e6cd6555103be9b61579ce44be1086ed08"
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
