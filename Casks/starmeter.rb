cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.62"
  sha256 arm:   "171219e73b7d8b2a08aefc31da6405ff36b130fe5c107b64ef3f6dc7ffa6818b",
         intel: "9422c4e85b0cdee613b2d640b1f5d784cf4527c619c2e510e1c8a18b2bba9d96"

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
