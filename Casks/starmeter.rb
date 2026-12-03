cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.38"
  sha256 arm:   "23b59b559402b177d084347d896a9f80be5e49a1f7de9fcf726ec7aa85ddd840",
         intel: "47229332ea0b5887485e66bf35a15dc74c91e10448cc8efec5a81016b7804038"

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
