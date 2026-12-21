cask "lunabox" do
  version "2.2.0"
  sha256 "620ce7bf262b415f14c9441a4a8ee18d0b6afa8a968e32d50fbd20eeaae7288b"

  url "https://github.com/Saramanda9988/LunaBox/releases/download/v#{version}/LunaBox-#{version}-macos-arm64.dmg"
  name "LunaBox"
  desc "Visual novel manager and game statistics tracker"
  homepage "https://github.com/Saramanda9988/LunaBox"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "LunaBox.app"

  zap trash: [
    "~/Library/Application Support/io.github.saramanda9988.lunabox",
    "~/Library/Caches/io.github.saramanda9988.lunabox",
    "~/Library/Preferences/io.github.saramanda9988.lunabox.plist",
    "~/Library/Saved Application State/io.github.saramanda9988.lunabox.savedState",
  ]
end
