cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.58"
  sha256 arm:   "fe1f4673939c86e0cce5d5fc08d1c1d6efa63e057b10f4270f7055e344877c1d",
         intel: "f529b2866d0853285eaec5d39ec846298c55684af83f17a3f48b1d844f0a6bd9"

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
