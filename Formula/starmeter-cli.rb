class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.51"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.51/starmeter-6.0.51-macos-cli.tar.gz"
    sha256 "2d2d2e0285445f7f6b455e7f00350d641a5fe86741ba723e5f71fc7b81db2c51"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.51/starmeter-6.0.51-linux-x64-cli.tar.gz"
      sha256 "99455ee22d3a30061514af36f3e664a2e4967193dd3c89b926efe1d063c7c456"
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
