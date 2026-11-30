cask "winc" do
  version "0.2.145"
  sha256 "cd28c607f4ac78f3dfc5f70f3ffb73b8e8b39d6bd61bd960e43ed3eb3c582d4a"

  url "https://winc.si/releases/Winc-#{version}-macos-arm64.dmg"
  name "Winc"
  desc "Fast native code editor built in Rust"
  homepage "https://winc.si/"

  livecheck do
    url "https://winc.si/releases/appcast-macos-arm64.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "winc.app"

  zap trash: [
    "~/Library/Application Support/com.deeix.winc",
    "~/Library/Caches/com.deeix.winc",
    "~/Library/Preferences/com.deeix.winc.plist",
    "~/Library/Saved Application State/com.deeix.winc.savedState",
  ]
end
