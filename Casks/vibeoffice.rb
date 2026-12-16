cask "vibeoffice" do
  version "2026.12.13-1b035e"
  sha256 "2bdeb6efab3f4cb37535fc3f0db5f7e4b7f21084f9a392380a430419e5afcdc5"

  url "https://github.com/tcchen2026/VibeOffice/releases/download/v#{version}/VibeOffice-macOS.dmg"
  name "VibeOffice"
  desc "Desktop office suite"
  homepage "https://github.com/tcchen2026/VibeOffice"

  livecheck do
    url :url
    regex(/^v(\d+(?:\.\d+)+-[a-f0-9]+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "VibeOffice.app"

  zap trash: [
    "~/Library/Application Support/work.vibeoffice.desktop",
    "~/Library/Caches/work.vibeoffice.desktop",
    "~/Library/Preferences/work.vibeoffice.desktop.plist",
    "~/Library/Saved Application State/work.vibeoffice.desktop.savedState",
  ]
end
