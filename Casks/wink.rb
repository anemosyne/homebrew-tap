cask "wink" do
  version "1.0.0"
  sha256 "81a0ef1d5050bce6f24233514c67255d6c47f468f741c62366a8d848298ac86f"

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
