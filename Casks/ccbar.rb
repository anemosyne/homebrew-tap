cask "ccbar" do
  version "1.1.90"
  sha256 "7379dcc961f556a457945c82cc8c6199a3b9e2787040b7020d89ce3a86d51f7b"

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
