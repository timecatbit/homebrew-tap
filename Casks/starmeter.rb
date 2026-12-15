cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.65"
  sha256 arm:   "b0eae89ae1fe67eb35a30e00396fba8ffbd00f05b18f6792b76d783ba11d2bdc",
         intel: "b3116aaea545d9fc27ca303a19baec9eda45388a941e9e89189ab659fe8ac8df"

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
