cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.53"
  sha256 arm:   "1204237435dbecd9b0f222dfc33e606f185ea80ad04d61c2f71f179e257ae356",
         intel: "ff9ffc916a2f383c104fe9115600269a6abf4179397225f27b55c75d4bdd41ef"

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
