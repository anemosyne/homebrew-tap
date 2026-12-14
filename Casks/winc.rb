cask "winc" do
  version "0.3.539"
  sha256 "35ca8f8d0ffd8b0b929dabe467fe72d59cfbdec2d65cefcdd98ea16ed12ca600"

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
