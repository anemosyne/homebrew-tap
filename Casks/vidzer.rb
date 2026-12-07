cask "vidzer" do
  version "1.2.3"
  sha256 "808689a607403f28c5dbcb4bb0137865f548e35cf81d25a2ea31c0c6f1a32903"

  url "https://github.com/vidzer-app/vidzer-releases/releases/download/v#{version}/Vidzer-#{version}-macos-arm64.dmg"
  name "Vidzer"
  desc "Video player for local files, NAS, Emby, Jellyfin and Plex"
  homepage "https://vidzer.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Vidzer.app"

  zap trash: [
    "~/Library/Application Support/app.vidzer.vidzer",
    "~/Library/Caches/app.vidzer.vidzer",
    "~/Library/Preferences/app.vidzer.vidzer.plist",
    "~/Library/Saved Application State/app.vidzer.vidzer.savedState",
  ]
end
