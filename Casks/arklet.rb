cask "arklet" do
  version "0.7.1"
  sha256 "12f5bb062304158145f0a2e5b725114b99453495393322513ef4fe867b7ec847"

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
