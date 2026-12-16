class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.67"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.67/starmeter-6.0.67-macos-cli.tar.gz"
    sha256 "f6f9299838808a8b79577d77dac80d30f9d0c877fe6a8170cc3a72ff574e2172"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.67/starmeter-6.0.67-linux-x64-cli.tar.gz"
      sha256 "15860960d3995acb8b317b5ea5e2d789742da9c83b45fd888939cce95d704abf"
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
