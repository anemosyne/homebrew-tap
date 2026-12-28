cask "bilisail" do
  version "1.3.4+7"
  sha256 "a7cce40e4c65c5c2db0d55dec6bfc343327c054d75f8f48219de666d68b92813"

  url "https://github.com/CKopoer/BiliSail/releases/download/v#{version.gsub("+", "%2B")}/BiliSail-#{version.gsub("+", "%2B")}-macos-arm64.dmg"
  name "BiliSail"
  desc "Bilibili client with danmaku support"
  homepage "https://github.com/CKopoer/BiliSail"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+(?:\+\d+)?)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "BiliSail.app"

  zap trash: [
    "~/Library/Application Support/dev.bilisail.bilisail",
    "~/Library/Caches/dev.bilisail.bilisail",
    "~/Library/Preferences/dev.bilisail.bilisail.plist",
    "~/Library/Saved Application State/dev.bilisail.bilisail.savedState",
  ]
end
