cask "wmind" do
  version "1.4.0"
  sha256 "ba8c38ded5fc4dfa932b2458d0f72afd0ff3275a6215bf588f5fc2f1af86fe37"

  url "https://github.com/getwmind/wmind/releases/download/desktop-v#{version}/Wmind-#{version}-arm64.dmg"
  name "Wmind"
  desc "Mind mapping editor"
  homepage "https://github.com/getwmind/wmind"

  livecheck do
    url :url
    regex(/^desktop-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Wmind.app"

  zap trash: [
    "~/Library/Application Support/app.wmind.desktop",
    "~/Library/Caches/app.wmind.desktop",
    "~/Library/Preferences/app.wmind.desktop.plist",
    "~/Library/Saved Application State/app.wmind.desktop.savedState",
  ]
end
