cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.51"
  sha256 arm:   "b2fa595861222f9c62e0f0f9438afeaa57072ef005b35c48cd04012fa0d2a53f",
         intel: "ee92cdc69755a2813f3439226522c6592473cc291d84a8c2f57fedb15a81e552"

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
