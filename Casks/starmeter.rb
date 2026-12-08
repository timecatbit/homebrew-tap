cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.48"
  sha256 arm:   "70672afb26025ca13f077ff3e30dd5ac8da8bc74d8003b9333272ba189f90f5f",
         intel: "655236cba26ea9c80b9e5a5de0cbab8eab812168031d71fc1e7a8740bc201057"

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
