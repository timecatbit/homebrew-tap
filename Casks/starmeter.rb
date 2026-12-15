cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.66"
  sha256 arm:   "43527d3ea515f38aa553950b5f6544d0afc6ff54391f4f5380147fc832952a8b",
         intel: "cefb2c8e6db2e3242c4bd5f1d8f749e26a3baab946688e63bf09dea253015e58"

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
