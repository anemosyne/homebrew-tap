cask "vidzer" do
  version "1.3.1"
  sha256 "103a656961080b2febfe6107bfa8096a01f99c097865040069aa8e0438133de4"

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
