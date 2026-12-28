cask "peekpin" do
  version "0.3.3"
  sha256 "645c04111bb2f029570b8eeb56b5251d4f44d5dec65346128641f9bb96fee2ed"

  url "https://updates.peekpin.com/releases/PeekPin-#{version}.dmg"
  name "PeekPin"
  desc "Pin floating previews on top of other windows"
  homepage "https://peekpin.com/"

  livecheck do
    url "https://updates.peekpin.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "PeekPin.app"

  zap trash: [
    "~/Library/Application Support/com.peekpin.app",
    "~/Library/Caches/com.peekpin.app",
    "~/Library/Preferences/com.peekpin.app.plist",
    "~/Library/Saved Application State/com.peekpin.app.savedState",
  ]
end
