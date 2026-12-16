cask "clearbar" do
  version "1.0.1"
  sha256 "f1376435d81f34a6fe95aece5683746c66eeec815a35ed61bc09afc8c3b96c65"

  url "https://github.com/limingming66/clear-bar/releases/download/v#{version}/ClearBar.zip"
  name "ClearBar"
  desc "Menu bar customization utility"
  homepage "https://github.com/limingming66/clear-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "ClearBar.app"

  zap trash: [
    "~/Library/Application Support/io.github.limingming66.ClearBar",
    "~/Library/Caches/io.github.limingming66.ClearBar",
    "~/Library/Preferences/io.github.limingming66.ClearBar.plist",
    "~/Library/Saved Application State/io.github.limingming66.ClearBar.savedState",
  ]
end
