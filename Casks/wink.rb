cask "wink" do
  version "1.6.0"
  sha256 "4b7d4439ca09dfba9a468b1f2f2e3571c534a879b656c9743a4b8fc5252afbfd"

  url "https://runwink.link/downloads/Wink-#{version}-arm64.dmg"
  name "Wink"
  desc "Keyboard-driven window switcher"
  homepage "https://runwink.link/"

  livecheck do
    url "https://runwink.link/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wink.app"

  zap trash: [
    "~/Library/Application Support/com.nada.wink",
    "~/Library/Caches/com.nada.wink",
    "~/Library/Preferences/com.nada.wink.plist",
    "~/Library/Saved Application State/com.nada.wink.savedState",
  ]
end
