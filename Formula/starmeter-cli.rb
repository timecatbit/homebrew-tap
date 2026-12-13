class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.61"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.61/starmeter-6.0.61-macos-cli.tar.gz"
    sha256 "c66c51ed2f132bca09fb992dc9ab3f855d593e39b9400a98d0f229901f118f0f"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.61/starmeter-6.0.61-linux-x64-cli.tar.gz"
      sha256 "6b2c5d4884497e83d77ac0b2a970117ac22a9aa1afdc95c356db3b97a29ec687"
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
