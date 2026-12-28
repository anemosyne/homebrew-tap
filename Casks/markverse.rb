cask "markverse" do
  version "0.2.4"
  sha256 "57cf3ce58b482ee7d4584b60490a9c0856383d624cd116527d4401fddb3f084f"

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
