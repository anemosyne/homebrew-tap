cask "mash" do
  version "0.40.0"
  sha256 "be30d6a2b0baae34354d2d4790dec7cee38f9602fa49738b656490c3f9e4b0d7"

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
