cask "imference-desktop-go" do
  version "0.8.1"
  sha256 "b94797baa8fcfde07d204b8ac3e214201c3154d954327038acb57a67c7adbf91"

  url "https://github.com/Publikey/imference-desktop/releases/download/v#{version}/imference-desktop-go-macos-universal.dmg"
  name "imference-desktop-go"
  desc "Generate AI images and videos on local or cloud GPU"
  homepage "https://github.com/Publikey/imference-desktop"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "imference-desktop-go.app"

  zap trash: [
    "~/Library/Application Support/com.imference.desktop",
    "~/Library/Caches/com.imference.desktop",
    "~/Library/Preferences/com.imference.desktop.plist",
    "~/Library/Saved Application State/com.imference.desktop.savedState",
  ]
end
