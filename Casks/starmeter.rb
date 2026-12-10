cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.56"
  sha256 arm:   "d76c3bdacdaa01429b9abbbb0db67c11027b11fddd21cead8c760a8f26d88037",
         intel: "1664edfff50d1dba6f5dbb28b39d12f2ce08f66775fff77e18e12a001cff51d8"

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
