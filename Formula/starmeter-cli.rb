class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.56"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.56/starmeter-6.0.56-macos-cli.tar.gz"
    sha256 "28ab95f0d71ab77589ae7fd5f3616ee1ef42293e6e8a6f85ef780598fc4a16f5"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.56/starmeter-6.0.56-linux-x64-cli.tar.gz"
      sha256 "d0502594ce62f57c78c2a3c8c9f5cd16caf4b7ac1ace9af569a3fb6643e080c3"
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
