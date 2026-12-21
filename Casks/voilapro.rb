cask "voilapro" do
  version "1.7.14"
  sha256 "e742c4a79ba6695ba04b86f89b2b999a80fba66d31f03f6e57b7371dcb1a6606"

  url "https://voilapro.app/releases/VoilaPro-#{version}.dmg"
  name "Voilà Pro"
  desc "Offline real-time voice dictation"
  homepage "https://voilapro.app/"

  livecheck do
    url "https://voilapro.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Voila.app"

  zap trash: [
    "~/Library/Application Support/app.voilapro",
    "~/Library/Caches/app.voilapro",
    "~/Library/Preferences/app.voilapro.plist",
    "~/Library/Saved Application State/app.voilapro.savedState",
  ]
end
