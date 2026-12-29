cask "velair" do
  arch arm: "-arm64"

  version "0.5.16"
  sha256 arm:   "dd610ef9850b76609ebca379cc6a188d475e0510daf5be95cfff5115f178395a",
         intel: "6a88eafea50f6ee42f6090a1ef66777817160252c26284eedc2961ed8522d406"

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
