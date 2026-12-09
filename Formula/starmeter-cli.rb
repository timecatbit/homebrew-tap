class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.53"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.53/starmeter-6.0.53-macos-cli.tar.gz"
    sha256 "1410eb064b8feb4737e70555116a3903a186a73d7eef9c996e7d7f7a1f817db5"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.53/starmeter-6.0.53-linux-x64-cli.tar.gz"
      sha256 "9567bb43654eae016c76406da87b4e32aedf1efd484ff1f11f28735cb697d756"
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
