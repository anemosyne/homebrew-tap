cask "mash" do
  version "0.41.0"
  sha256 "a4550f360f36ae5b393d8d500c2ee49ebca720f6f6e4bc9154f59a21c50fbf1a"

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
