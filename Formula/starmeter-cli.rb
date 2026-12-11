class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.60"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.60/starmeter-6.0.60-macos-cli.tar.gz"
    sha256 "8777975e5628be3c7ce2883b4094222a671c64329446014b9547e77fdbdbeae6"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.60/starmeter-6.0.60-linux-x64-cli.tar.gz"
      sha256 "e074b9c5505199c75a9f39feeb4e85d9563843b6c79e79f47a870e04ed7639c9"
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
