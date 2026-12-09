cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.52"
  sha256 arm:   "fb71ffd4acc6ad8427df18e74b4a957bb2d988debb254c32a2932cec707977b6",
         intel: "3b4c542dec40c44d39cfa19011fa3de98a3586040ad2ab87a24d9bf6e7888f2c"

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
