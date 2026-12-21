cask "ccbar" do
  version "1.1.81"
  sha256 "aa43b8e04d8e3e38c074327d702fb14abcd10b7c448b8027e1e6c310aa0d532b"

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
