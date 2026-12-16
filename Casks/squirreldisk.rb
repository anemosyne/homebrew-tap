cask "squirreldisk" do
  version "2.6.1"
  sha256 "13ce189cb60d1b3c7c2983c5a9618d6c9a0ea09788c8a4d050290ef59f897e0a"

  url "https://github.com/adileo/squirreldisk/releases/download/v#{version}/SquirrelDisk-macOS.dmg"
  name "SquirrelDisk"
  desc "Disk usage analyzer"
  homepage "https://github.com/adileo/squirreldisk"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "SquirrelDisk.app"

  zap trash: [
    "~/Library/Application Support/com.squirreldisk.app",
    "~/Library/Caches/com.squirreldisk.app",
    "~/Library/Preferences/com.squirreldisk.app.plist",
    "~/Library/Saved Application State/com.squirreldisk.app.savedState",
  ]
end
