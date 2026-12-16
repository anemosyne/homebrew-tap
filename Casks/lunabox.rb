cask "lunabox" do
  version "2.1.2"
  sha256 "8a77fe3dbbadb066cf9f133d7588edc7e1b4e4ac6d27b7c0aae3bcebb33085c8"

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
