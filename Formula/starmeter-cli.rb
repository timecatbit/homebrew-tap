class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.66"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.66/starmeter-6.0.66-macos-cli.tar.gz"
    sha256 "bbf4c0ebd21cfa20653e2e76c435c4f804086fc52a1e98e0d99db48c83b05d6e"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.66/starmeter-6.0.66-linux-x64-cli.tar.gz"
      sha256 "c99d55f74d2cf9e8a7dd238e7fe1b41eaf447581a70dd17a896251fa93c5af33"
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
