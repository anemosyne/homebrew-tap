cask "ccbar" do
  version "1.1.85"
  sha256 "658f0ac2259c319a9bc11020f6dde9e06f69c7714049d3f37b4b4fe5f14781a9"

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
