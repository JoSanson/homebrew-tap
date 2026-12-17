cask "velair" do
  arch arm: "-arm64"

  version "0.5.12"
  sha256 arm:   "7d2e9c0af02eee2ae9acf8732669c2cb80ff630225dc4d78f617a0e2039f8f68",
         intel: "938cc0d39b81a2cfdf740c9944ac9082e6570bc65c5a7d62314b863828127b98"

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
