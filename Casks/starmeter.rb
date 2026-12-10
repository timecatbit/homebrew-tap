cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.59"
  sha256 arm:   "4806b411628d2b78a070bd047aa9501eb7545351d86f2dd6e5c3199f1740206c",
         intel: "66194d20df19b53082217020b5e6b67cbff8dc65a36953993b6ca4acc5997b06"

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
