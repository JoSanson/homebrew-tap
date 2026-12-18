cask "velair" do
  arch arm: "-arm64"

  version "0.5.13"
  sha256 arm:   "820e86863d9aaf21cb52a23154bba02c935b8dcf8ac05118aacb4c15ea52a083",
         intel: "5316029cbbca558744caeb22ca08456befa1e503a4c6cb46e3b4858afb1e79c7"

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
