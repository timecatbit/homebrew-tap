cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.37"
  sha256 arm:   "22fc307b553a3880d2ee91902869c06065b3591d50ed3bbf0af12f05fce0f67c",
         intel: "1cec42785f858302b9d3f4da2881c4cb670fbac433ad63957e213ea118dfa6be"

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
