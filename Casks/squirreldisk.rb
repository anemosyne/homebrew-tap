cask "squirreldisk" do
  version "2.7.0"
  sha256 "3acf1bbf59ae9902fd1443da59fd7e2d55781891bae7df719f695468f34c4f4e"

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
