cask "markverse" do
  version "0.2.5"
  sha256 "4043246da75fd4c8f5e005fe8a8e2b9141bc0a6e4ee06871c23553ebe237adf3"

  url "https://github.com/markverse-app/markverse/releases/download/v#{version}/MarkVerse-v#{version}-macos-arm64.dmg"
  name "MarkVerse"
  desc "Markdown editor"
  homepage "https://github.com/markverse-app/markverse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "MarkVerse.app"

  zap trash: [
    "~/Library/Application Support/dev.markverse.app",
    "~/Library/Caches/dev.markverse.app",
    "~/Library/Preferences/dev.markverse.app.plist",
    "~/Library/Saved Application State/dev.markverse.app.savedState",
  ]
end
