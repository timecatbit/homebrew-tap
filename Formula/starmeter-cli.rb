class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.64"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.64/starmeter-6.0.64-macos-cli.tar.gz"
    sha256 "8b00b2dcb9a8c3ec14436b0477a7b49fee70dae9939d049ddae15794ebde1103"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.64/starmeter-6.0.64-linux-x64-cli.tar.gz"
      sha256 "61c176dbe871f7aa29d2e90ba472f1ce77db64ac48689bb231fc91b523225d8f"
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
