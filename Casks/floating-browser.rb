cask "floating-browser" do
  version "0.2.12"
  sha256 "2b7d936c5a894bab43261de9062bb7a37d929e3d10c3e355282a9dc129dda6d1"

  url "https://floating-browser.xyptkd.cn/downloads/floating-browser-#{version}-macos-arm64.dmg"
  name "悬浮浏览器"
  desc "Floating window browser"
  homepage "https://floating-browser.xyptkd.cn/"

  livecheck do
    url :homepage
    regex(/floating-browser[._-]v?(\d+(?:\.\d+)+)[._-]macos[._-]arm64\.dmg/i)
  end

  depends_on :macos

  app "悬浮浏览器.app"

  zap trash: [
    "~/Library/Application Support/com.jiamuqing.floatingbrowser",
    "~/Library/Caches/com.jiamuqing.floatingbrowser",
    "~/Library/Preferences/com.jiamuqing.floatingbrowser.plist",
    "~/Library/Saved Application State/com.jiamuqing.floatingbrowser.savedState",
  ]
end
