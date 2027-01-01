cask "ccbar" do
  version "1.1.92"
  sha256 "d86fac93ccd71d542c04d5544b05a4221b9d10894e5b7ef51d32c74e797bd514"

  url "https://github.com/nanvon/cc-bar/releases/download/v#{version}/CCBar.dmg"
  name "CCBar"
  desc "Usage and quota monitor for AI coding assistants"
  homepage "https://github.com/nanvon/cc-bar"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "CCBar.app"

  zap trash: [
    "~/Library/Application Support/com.nanvon.ccbar",
    "~/Library/Caches/com.nanvon.ccbar",
    "~/Library/Preferences/com.nanvon.ccbar.plist",
    "~/Library/Saved Application State/com.nanvon.ccbar.savedState",
  ]
end
