cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.55"
  sha256 arm:   "56b1eecd6a9aab93521133d24700a67cb2fe23df08af459ae5f736ae455d9d55",
         intel: "2889dc900af20d2e2700f6902cc9d41d33d04e17af7dc53ceee891717cdebd90"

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
