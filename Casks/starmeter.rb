cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.54"
  sha256 arm:   "67e756d50e6c50d8edefd0b73a12ebae3e96692d0a3949ed0a3dda53ecb6c25e",
         intel: "f8bebbe21871dddb0e68cd1a9fcbf74439d9586c681e43f5e88cfe33d4eca5c9"

  url "https://github.com/timecatbit/starmeter/releases/download/v#{version}/starmeter-#{version}-macos-#{arch}.dmg"
  name "Starmeter"
  desc "Menu bar monitor for AI coding tools' token usage, costs and limits"
  homepage "https://github.com/timecatbit/starmeter"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself in place from its GitHub releases (应用内升级): brew upgrade leaves it to that.
  auto_updates true
  depends_on macos: :ventura

  app "Starmeter.app"

  zap trash: "~/Library/Caches/Token Monitor"
end
