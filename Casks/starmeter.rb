cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.64"
  sha256 arm:   "50063d5895294cb45da933ee2e2cce0676fe005e5e9a8e40e4a97d0d200c3c78",
         intel: "424eab4c198bfbbb654d13c372993681a1c0de1e1438c0d6d35955e2c1cf88bf"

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
