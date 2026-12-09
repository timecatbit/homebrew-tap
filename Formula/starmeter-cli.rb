class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.54"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.54/starmeter-6.0.54-macos-cli.tar.gz"
    sha256 "62fe1c0bfce25dd5b852e2e65abb8617d83481263a82489612f95bb1ef0debd4"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.54/starmeter-6.0.54-linux-x64-cli.tar.gz"
      sha256 "a4ceba44a929a393766d8064ace45363ffff8350429cb51d28bfda14e9809fae"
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
