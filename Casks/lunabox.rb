cask "lunabox" do
  version "2.3.0"
  sha256 "20fb94bdce147730d1d42745edca73a04b3a92c4cc0e2a1dc06c2d90566e335d"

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
