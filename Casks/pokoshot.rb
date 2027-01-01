cask "pokoshot" do
  version "1.8.2"
  sha256 "15d4f1856f2d4c6770d337abc7020bfbb0fdfbd816b41b2fbb959042b0185aa0"

  url "https://download.pokoshot.app/PokoShot-#{version}.zip"
  name "PokoShot"
  desc "Screenshot and screen recording tool"
  homepage "https://pokoshot.app/"

  livecheck do
    url "https://download.pokoshot.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "PokoShot.app"

  zap trash: [
    "~/Library/Application Support/app.pokoshot.mac",
    "~/Library/Caches/app.pokoshot.mac",
    "~/Library/Preferences/app.pokoshot.mac.plist",
    "~/Library/Saved Application State/app.pokoshot.mac.savedState",
  ]
end
