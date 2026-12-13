cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.61"
  sha256 arm:   "f4f4cb6e35ee94e8f747c8440a7dd05e5826920a33cc556baa2f64975304303d",
         intel: "37db6101b6c32372b3ec90eec9dae2eaf504cab0696f57f8a9180bf5342f6eee"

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
