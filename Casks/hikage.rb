cask "hikage" do
  version "0.11.1"
  sha256 "a5cbce7db1a064d217cabea62b980740ee6bde30efad6c17a6e1c70a1516f984"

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
