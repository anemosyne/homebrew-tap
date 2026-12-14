cask "mash" do
  version "0.38.0"
  sha256 "2ca0cc88e417b2bf74a894e0a43bf7c3c5d8cadb51649c4c1f8be2a2976b2f04"

  url "https://github.com/ZaiZheTingDun/mash-app/releases/download/v#{version}/Mash_#{version}_aarch64.dmg"
  name "Mash"
  desc "Automation tool for Fate/Grand Order"
  homepage "https://docs.mash.xiaotongx.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mash.app"

  zap trash: [
    "~/Library/Application Support/com.xiaotongx.mash",
    "~/Library/Caches/com.xiaotongx.mash",
    "~/Library/Preferences/com.xiaotongx.mash.plist",
    "~/Library/Saved Application State/com.xiaotongx.mash.savedState",
  ]
end
