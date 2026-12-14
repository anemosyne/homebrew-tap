cask "voilapro" do
  version "1.7.13"
  sha256 "88382ecb454845513c47accaaa48a22154542397ecc6e1295aa2c3c5f9c5c2e1"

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
