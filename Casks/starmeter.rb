cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.39"
  sha256 arm:   "3226ca8d54545f484d79bab45629a52a17c547f01ae859c2df1802a411ce089e",
         intel: "5d2dcf8d12796bce3e7f39e2fb965a4ca0d5e92006d626aa2821227671844c3c"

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
