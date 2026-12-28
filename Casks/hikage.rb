cask "hikage" do
  version "0.13.0"
  sha256 "b624a6fc8e6a95bc7ce77d6dd1cbd6a517371eecf0e7d48ecf2c2791a0f52916"

  url "https://downloads.hikage.app/app.hikage.Hikage/stable/Hikage-#{version}-macOS.zip"
  name "Hikage"
  desc "Automatic local time tracker for apps and websites"
  homepage "https://hikage.app/"

  livecheck do
    url "https://updates.hikage.app/app.hikage.Hikage/stable/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Hikage.app"

  zap trash: [
    "~/Library/Application Support/app.hikage.Hikage",
    "~/Library/Caches/app.hikage.Hikage",
    "~/Library/Preferences/app.hikage.Hikage.plist",
    "~/Library/Saved Application State/app.hikage.Hikage.savedState",
  ]
end
