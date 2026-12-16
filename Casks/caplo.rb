cask "caplo" do
  version "0.3.0"
  sha256 "7d2a47cd9ecc4700059cde74d1113d49c7c39aa6d41f4e30385d1e296c1f6691"

  url "https://download.caplo.app/releases/#{version}/Caplo-#{version}.dmg"
  name "Caplo"
  desc "Screen recorder with automatic zoom"
  homepage "https://caplo.app/"

  livecheck do
    url "https://download.caplo.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Caplo.app"

  zap trash: [
    "~/Library/Application Support/com.caplo.app",
    "~/Library/Caches/com.caplo.app",
    "~/Library/Preferences/com.caplo.app.plist",
    "~/Library/Saved Application State/com.caplo.app.savedState",
  ]
end
