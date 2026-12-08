cask "starmeter" do
  arch arm: "apple-silicon", intel: "intel"

  version "6.0.50"
  sha256 arm:   "2ef81687d07b3a0b56eddbcba4e01257ee63463bedbbb0b44d137800cd4a87e8",
         intel: "1dbb8e3673080e0deb8607e92dec904725e62e52106fe1facb804d61136d176f"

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
