class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.55"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.55/starmeter-6.0.55-macos-cli.tar.gz"
    sha256 "9cae17554b1eb11ae871de591fb554a2eb835306eb19114bdfaf38a916540037"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.55/starmeter-6.0.55-linux-x64-cli.tar.gz"
      sha256 "ee6b13a1fbfd9235ef9ff59a936711d0709f1f47d514a21a5d18d74a25bb24ba"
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
