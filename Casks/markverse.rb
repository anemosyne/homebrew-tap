cask "markverse" do
  version "0.2.1"
  sha256 "2b5772c55d651ad54c36dfd955b4309e0b72123985fefad426b1d9d673d47c4d"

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
