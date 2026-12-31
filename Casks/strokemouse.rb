cask "strokemouse" do
  version "0.0.43"
  sha256 "91c407a7b9fb5cd6c66e64cddcdab14a9b3933dcc3be0eb2c0e62af7d0ac9b9f"

  url "https://github.com/Licoy/StrokeMouse/releases/download/v#{version}/StrokeMouse-macos-arm64.dmg"
  name "StrokeMouse"
  desc "Mouse gesture customization tool"
  homepage "https://github.com/Licoy/StrokeMouse"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "StrokeMouse.app"

  zap trash: [
    "~/Library/Application Support/com.strokemouse.app",
    "~/Library/Caches/com.strokemouse.app",
    "~/Library/Preferences/com.strokemouse.app.plist",
    "~/Library/Saved Application State/com.strokemouse.app.savedState",
  ]
end
