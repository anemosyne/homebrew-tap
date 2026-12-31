cask "pokoshot" do
  version "1.8.1"
  sha256 "c2294e903ec3a13ddbde1f9c3c1f82206dd3a9a06862492eccef883132ba5b1c"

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
