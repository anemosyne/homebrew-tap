cask "wink" do
  version "1.4.0"
  sha256 "219c03a83225421ec6c647ce2a14372bd10cfa132e4ee87b5e5a46fcff2217fa"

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
