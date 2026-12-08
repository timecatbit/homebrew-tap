cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.49"
  sha256 arm:   "231bbbf64af2c2a8f0bda718db899b55b3a98768cbda366e3936c1bc48d61ce4",
         intel: "5ef4dd4ff8c5bd6fd7d57c7b8816e1989963d504afb6e373fba7a02447db6b9c"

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
