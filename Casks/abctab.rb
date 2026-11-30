cask "abctab" do
  version "1.5.1"
  sha256 "c7c2595efc5a3e410c8fc1a1c238a59c8762c4371acd34b365039bd43afde216"

  url "https://solocraft.app/downloads/AbcTab-#{version}.dmg"
  name "AbcTab"
  desc "First-letter app and window switcher"
  homepage "https://solocraft.app/abctab.html"

  # 下载入口 302 到带版本号的 dmg
  livecheck do
    url "https://solocraft.app/download/abctab"
    strategy :header_match
  end

  depends_on macos: :sonoma

  app "AbcTab.app"

  zap trash: [
    "~/Library/Application Support/app.solocraft.abctab",
    "~/Library/Caches/app.solocraft.abctab",
    "~/Library/Preferences/app.solocraft.abctab.plist",
    "~/Library/Saved Application State/app.solocraft.abctab.savedState",
  ]
end
