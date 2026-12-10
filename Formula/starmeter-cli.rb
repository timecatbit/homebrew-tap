class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.58"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.58/starmeter-6.0.58-macos-cli.tar.gz"
    sha256 "c108dd2e98da60622f76bcc4b299355bee4ebe0db8bca297fe02b024c01accb0"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.58/starmeter-6.0.58-linux-x64-cli.tar.gz"
      sha256 "5c1aef3ac2b8de30e5365108f22df97ada7b6ec21e3bba870b3fe0380f229ded"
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
