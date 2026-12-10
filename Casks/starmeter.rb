cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.57"
  sha256 arm:   "74a6cf13a05f8434f5d078794e9a2ee20668275db6a9bd112b9da88474d18d3f",
         intel: "c60159f0962291dcb478354803cfb9d462eb977240e287b99ddad63864ba0464"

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
