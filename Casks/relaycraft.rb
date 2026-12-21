cask "relaycraft" do
  version "1.8.0"
  sha256 "e2ac8557a852d038ab1cf2ef2cb154285450643c4d4b249ddaee5cfde8401d0a"

  url "https://github.com/relaycraft/relaycraft/releases/download/v#{version}/RelayCraft_#{version}_universal-apple-darwin.dmg"
  name "RelayCraft"
  desc "AI-native network debugging tool"
  homepage "https://github.com/relaycraft/relaycraft"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "RelayCraft.app"

  zap trash: [
    "~/Library/Application Support/com.relaycraft.app",
    "~/Library/Caches/com.relaycraft.app",
    "~/Library/Preferences/com.relaycraft.app.plist",
    "~/Library/Saved Application State/com.relaycraft.app.savedState",
  ]
end
