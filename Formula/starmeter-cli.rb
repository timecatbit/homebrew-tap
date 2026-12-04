class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.39"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.39/starmeter-6.0.39-macos-cli.tar.gz"
    sha256 "24285cb7d7bbf806f2e75b29e5c71d119c2ff7f325b9f06515f4733f222ff414"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.39/starmeter-6.0.39-linux-x64-cli.tar.gz"
      sha256 "06582ec78474a2294bdd8584f340911d790e315282e0f9d81399fc9ed29ad727"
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
