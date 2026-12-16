cask "encopy" do
  version "0.5.1"
  sha256 "6084e9c124306f9a044009a3cfed67e4f6d8d4096ed5a966b3c1f92d3b8159c3"

  url "https://github.com/a1024053774/EnCopy/releases/download/v#{version}/EnCopy.dmg"
  name "EnCopy"
  desc "Clipboard history manager"
  homepage "https://github.com/a1024053774/EnCopy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "EnCopy.app"

  zap trash: [
    "~/Library/Application Support/app.encopy.EnCopy",
    "~/Library/Caches/app.encopy.EnCopy",
    "~/Library/Preferences/app.encopy.EnCopy.plist",
    "~/Library/Saved Application State/app.encopy.EnCopy.savedState",
  ]
end
