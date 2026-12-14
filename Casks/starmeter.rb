cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.63"
  sha256 arm:   "a49acdc372d24768377b03dc091c4c78e12666eb1313e37094d078fbc89ea31e",
         intel: "2f5a439d493d6b93590bcd774d8e928bf35cfd44d799ba72d34fcb5b18ad78b0"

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
