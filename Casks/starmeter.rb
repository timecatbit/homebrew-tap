cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.60"
  sha256 arm:   "54107d7e1a83b916cbe89ad37756b8c079ac11f1dde2dcc5fc141d18839dbeff",
         intel: "664383f3fe72b4f02a59eba809463de8e22a408feeeaba6316c1939e7e5e79c8"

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
