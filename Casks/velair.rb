cask "velair" do
  arch arm: "-arm64"

  version "0.5.14"
  sha256 arm:   "a5cd5954dd8062c61dc6dbc4415ca974bed57d2fe8032c2d0e91cd89bbdd8b93",
         intel: "7d44a7b6c801a2130852a4a1de45cb1742d3ad7f5ca7c6ce7d293629e0234474"

  url "https://github.com/JoSanson/velair/releases/download/v#{version}/Velair-#{version}#{arch}.dmg",
      verified: "github.com/JoSanson/velair/"
  name "Velair"
  desc "Open-source browser with Spaces, vertical tabs and a command bar"
  homepage "https://velair.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "Velair.app"

  zap trash: [
    "~/Library/Application Support/Velair",
    "~/Library/Caches/@velairdesktop-updater",
    "~/Library/Caches/app.vela.browser",
    "~/Library/Caches/app.vela.browser.ShipIt",
    "~/Library/Preferences/app.vela.browser.plist",
    "~/Library/Saved Application State/app.vela.browser.savedState",
  ]
end
