cask "abctab" do
  version "1.6.0"
  sha256 "0e983c0ad1871def1a324d2864a208b27d8871ca213b7201ac845da3f4a28685"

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
