cask "arklet" do
  version "0.6.0"
  sha256 "e3ce5b6c8ca3c5613a7370c1af4367f625be43fe509c348170682ee31fe522c0"

  url "https://downloads.arklet.app/Arklet-#{version}.dmg"
  name "Arklet"
  desc "Encrypted backup client powered by restic"
  homepage "https://arklet.app/"

  livecheck do
    url "https://downloads.arklet.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Arklet.app"

  zap trash: [
    "~/Library/Application Support/app.arklet.Arklet",
    "~/Library/Caches/app.arklet.Arklet",
    "~/Library/Preferences/app.arklet.Arklet.plist",
    "~/Library/Saved Application State/app.arklet.Arklet.savedState",
  ]
end
