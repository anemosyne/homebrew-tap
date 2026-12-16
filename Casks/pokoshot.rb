cask "pokoshot" do
  version "1.1.0"
  sha256 "0c895978e34468b44b0fc75bffc49755cbcdc2f0fe5fff19ebb68f572229b500"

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
