class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.50"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.50/starmeter-6.0.50-macos-cli.tar.gz"
    sha256 "cdcfa777ad304f2782d74f3cd1416e3fabdb4d73b3615f759ea5a6e51c470565"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.50/starmeter-6.0.50-linux-x64-cli.tar.gz"
      sha256 "0d0097629dc3d6e106e30232d6c25a9944bc827c2e689b74f0b9d4041609746f"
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
