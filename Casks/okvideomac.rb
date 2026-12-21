cask "okvideomac" do
  version "0.9.7"
  sha256 "46f546ebb68f6f3f7b8e41502c2f8d2930fb7671ba8b85fa45eaa20e42098a8f"

  url "https://github.com/yaolin-dev/OKVideoMac/releases/download/v#{version}/OKVideoMac-#{version}.dmg"
  name "OKVideoMac"
  desc "Native video client with libmpv playback"
  homepage "https://github.com/yaolin-dev/OKVideoMac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "OKVideoMac.app"

  zap trash: [
    "~/Library/Application Support/com.okvideomac.OKVideoMac",
    "~/Library/Caches/com.okvideomac.OKVideoMac",
    "~/Library/Preferences/com.okvideomac.OKVideoMac.plist",
    "~/Library/Saved Application State/com.okvideomac.OKVideoMac.savedState",
  ]
end
