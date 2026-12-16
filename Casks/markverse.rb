cask "markverse" do
  version "0.1.17"
  sha256 "5f6bae3e1b6cce2dab06fe5c73353ca6252e893620e7354db117c47b7b4841c4"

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
