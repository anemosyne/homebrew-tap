cask "visigrid" do
  version "0.58.0"
  sha256 "f2f2e8664813046d6fab4e9e8cf7b6baddff530ccc140559b46cf592c63a677e"

  url "https://github.com/VisiGrid/VisiGrid/releases/download/v#{version}/VisiGrid-macOS-universal.dmg"
  name "VisiGrid"
  desc "Spreadsheet editor"
  homepage "https://github.com/VisiGrid/VisiGrid"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "VisiGrid.app"

  zap trash: [
    "~/Library/Application Support/com.visigrid.app",
    "~/Library/Caches/com.visigrid.app",
    "~/Library/Preferences/com.visigrid.app.plist",
    "~/Library/Saved Application State/com.visigrid.app.savedState",
  ]
end
