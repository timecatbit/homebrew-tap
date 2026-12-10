class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.57"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.57/starmeter-6.0.57-macos-cli.tar.gz"
    sha256 "6c9ceeb1cc6efe261428b62be3b8b3bec6337dd76ebf68b1bb668187cb746526"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.57/starmeter-6.0.57-linux-x64-cli.tar.gz"
      sha256 "d6c218c853961ee2c4e5443abc3bcef055f84de7175fc9a0c519e62b59fea020"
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
