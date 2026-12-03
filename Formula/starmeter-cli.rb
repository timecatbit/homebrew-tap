class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.37"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.37/starmeter-6.0.37-macos-cli.tar.gz"
    sha256 "55c1c46322afa7583e30433d1323e103b7cdddb683f183c2b8c7b6f48ba88ff8"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.37/starmeter-6.0.37-linux-x64-cli.tar.gz"
      sha256 "1d938914226fcb78debb32727f124f8e63f6b9b75f70ee23a3db79486551fd83"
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
