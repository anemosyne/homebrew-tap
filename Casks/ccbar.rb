cask "ccbar" do
  version "1.1.77"
  sha256 "bd85b506e71391dc7e1e36fad75e70486ada41c017ace273ad1d25b0cc7a3911"

  url "https://github.com/nanvon/cc-bar/releases/download/v#{version}/CCBar.dmg"
  name "CCBar"
  desc "Usage and quota monitor for AI coding assistants"
  homepage "https://github.com/nanvon/cc-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CCBar.app"

  zap trash: [
    "~/Library/Application Support/com.nanvon.ccbar",
    "~/Library/Caches/com.nanvon.ccbar",
    "~/Library/Preferences/com.nanvon.ccbar.plist",
    "~/Library/Saved Application State/com.nanvon.ccbar.savedState",
  ]
end
