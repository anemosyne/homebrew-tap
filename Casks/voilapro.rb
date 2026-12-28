cask "voilapro" do
  version "1.7.15"
  sha256 "258f371f77b5dd5ee72a0b9fc7ca1ff5d143e634872e818bfc15b1246ffb7b62"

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
