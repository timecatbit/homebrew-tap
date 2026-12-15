class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.65"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.65/starmeter-6.0.65-macos-cli.tar.gz"
    sha256 "cff22d79066e61de8fff6c98bb85b1e1a5dd5223936bf139cd416fd0fc7f2cdb"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.65/starmeter-6.0.65-linux-x64-cli.tar.gz"
      sha256 "bd6c30fd1a16fb8b180d27314339d3e3611f156bff803a74ffb4d01d79a7198f"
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
