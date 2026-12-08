class StarmeterCli < Formula
  desc "Command-line view of AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"
  version "6.0.49"
  license "MIT"

  livecheck do
    url "https://github.com/timecatbit/starmeter"
    strategy :github_latest
  end

  on_macos do
    url "https://github.com/timecatbit/starmeter/releases/download/v6.0.49/starmeter-6.0.49-macos-cli.tar.gz"
    sha256 "584f9752b01f5f64d662cc4b07e9688e9e0a029db3f4312a7e1e64d580a5dd37"
  end

  on_linux do
    on_intel do
      url "https://github.com/timecatbit/starmeter/releases/download/v6.0.49/starmeter-6.0.49-linux-x64-cli.tar.gz"
      sha256 "cc2792f1234355088fbb2f9b15eb9d1f52b9b42604a57351261edb90b1df95e8"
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
