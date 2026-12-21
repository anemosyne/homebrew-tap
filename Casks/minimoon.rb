cask "minimoon" do
  version "4.7,40070"
  sha256 "50c4b277d7c2addfe3a788265c161d0965f97743514f1e059818c556c3ccd22a"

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
