cask "pokoshot" do
  version "1.4.0"
  sha256 "948e6ad8cc1f8dcdb16c568824a0fd0f1a74c36e0ec1ff5dd102c71ec8c1cee1"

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
