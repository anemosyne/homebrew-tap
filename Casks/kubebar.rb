cask "kubebar" do
  version "1.7.3"
  sha256 "2a6f8d21cb30a2baf1c9d28a04a8153911f56f8799c0596c07888603dddc0e05"

  url "https://kubebar.app/download/Kubebar-#{version}.dmg"
  name "Kubebar"
  desc "Native Kubernetes menu bar app"
  homepage "https://kubebar.app/"

  livecheck do
    url "https://kubebar.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "Kubebar.app"

  zap trash: [
    "~/Library/Application Support/com.nextty.kubebar",
    "~/Library/Caches/com.nextty.kubebar",
    "~/Library/Preferences/com.nextty.kubebar.plist",
    "~/Library/Saved Application State/com.nextty.kubebar.savedState",
  ]
end
