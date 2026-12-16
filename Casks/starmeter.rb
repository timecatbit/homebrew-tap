cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.67"
  sha256 arm:   "25c8ce5554e340c7a5eceef515eedb74ed5d223a6dffc19b1094f01b8d7f7612",
         intel: "65785b9d048cb0be76ededae7d859678b7ab002c3523dcb3486751678120d5e6"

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
