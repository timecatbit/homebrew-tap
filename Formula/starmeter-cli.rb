class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.38"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.38/starmeter-6.0.38-macos-cli.tar.gz"
    sha256 "cb05784cedbb10f0c2891a3d6985e3fede5ce8972549cb0cef437f532c187ecc"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.38/starmeter-6.0.38-linux-x64-cli.tar.gz"
      sha256 "abc2568f2d1052b914ac4fc15470a04ad5cb2f710271474c165540e963812ac1"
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
