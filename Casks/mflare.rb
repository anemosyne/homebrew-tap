cask "mflare" do
  version "0.13.3"
  sha256 "bb44e6928fe1df7f8054cf778615a0486e65e2e00289d57a2d18a4fe85da7909"

  url "https://releases.yuy1n.io/mflare/MFlare-#{version}.zip"
  name "MFlare"
  desc "Menu bar monitor for Cloudflare account usage and builds"
  homepage "https://yuy1n.io/mflare"

  livecheck do
    url "https://releases.yuy1n.io/mflare/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "MFlare.app"

  zap trash: [
    "~/Library/Application Support/io.yuy1n.mflare",
    "~/Library/Caches/io.yuy1n.mflare",
    "~/Library/Preferences/io.yuy1n.mflare.plist",
    "~/Library/Saved Application State/io.yuy1n.mflare.savedState",
  ]
end
