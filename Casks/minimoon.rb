cask "minimoon" do
  version "5.0.0,50000"
  sha256 "b221f129ca79155aa48ae29dd4a33ec4436dce0d65d8a181862a8268b24dca33"

  url "https://minimoon-dist.plastaq.com/MiniMoon-#{version.csv.first}+#{version.csv.second}.dmg"
  name "MiniMoon"
  desc "Compact music player"
  homepage "https://www.plastaq.com/minimoon"

  livecheck do
    url "https://minimoon-dist.plastaq.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "MiniMoon.app"

  zap trash: [
    "~/Library/Application Support/com.plastaq.music2",
    "~/Library/Caches/com.plastaq.music2",
    "~/Library/Preferences/com.plastaq.music2.plist",
    "~/Library/Saved Application State/com.plastaq.music2.savedState",
  ]
end
