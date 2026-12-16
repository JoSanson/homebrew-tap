cask "velair" do
  arch arm: "-arm64"

  version "0.5.10"
  sha256 arm:   "4e111be85e5feb6655ff4ba5dbad07bd8d909780c84d31aa22099fb06def72cd",
         intel: "f451d4f7a0b4126176540469fcc252855dbefb04e96933eb63bc045e62795411"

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
