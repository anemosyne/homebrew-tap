cask "clickmate" do
  version "1.3.8"
  sha256 "453c68a571347c82f978e9af73129e1bcde3ae90b109395e61942f0bf10fa1e1"

  url "https://github.com/Funnyrz/ClickMate/releases/download/v#{version}/ClickMate-#{version}-universal-unsigned.dmg"
  name "ClickMate"
  desc "Finder context-menu enhancer"
  homepage "https://github.com/Funnyrz/ClickMate"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "ClickMate.app"

  zap trash: [
    "~/Library/Application Support/com.zxacn.clickmate",
    "~/Library/Caches/com.zxacn.clickmate",
    "~/Library/Preferences/com.zxacn.clickmate.plist",
    "~/Library/Saved Application State/com.zxacn.clickmate.savedState",
  ]
end
