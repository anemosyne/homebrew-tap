cask "winc" do
  version "0.2.441"
  sha256 "8b52bcf02887c7d96a75841d54755038eec89dd25ca0fc000ca2a25de9f39b1a"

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
