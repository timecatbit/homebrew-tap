class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.52"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.52/starmeter-6.0.52-macos-cli.tar.gz"
    sha256 "abf1e09c3837a712da18d72d53c6ba5afe74e762517b094534f0b4e64318eeae"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.52/starmeter-6.0.52-linux-x64-cli.tar.gz"
      sha256 "1602847a784183fb7287e58dfb1e31203ef039ca249435a4896c23a69f3fa9d9"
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
