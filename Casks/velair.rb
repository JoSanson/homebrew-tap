cask "velair" do
  arch arm: "-arm64", intel: ""

  version "0.5.9"
  sha256 arm:   "ba4bfd906d0e7408338b7500edb19129f1bdb1ba39a54f0c6e15072b3f48f1f5",
         intel: "85521052336541aa585b66f03b36a895d9716aae604fc86f424b16bb5a4223d9"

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
  depends_on macos: ">= :monterey"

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
