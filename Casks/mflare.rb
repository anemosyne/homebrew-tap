cask "mflare" do
  version "0.12.1"
  sha256 "d36eb7a154e7b14c8ba9f5176bfa2314cfbb98598b021ed78954e6ef92edbe66"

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
