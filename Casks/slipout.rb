cask "slipout" do
  version "1.2.0"
  sha256 "c5ee3e00994ccf06a75a210865d8597d651c365bcb7dd074a350f5bdc00cfffd"

  url "https://downloads.slipout.app/Slipout-#{version}.dmg"
  name "Slipout"
  desc "Screen and input lock that prevents sleep"
  homepage "https://slipout.app/"

  livecheck do
    url :homepage
    regex(/Slipout[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Slipout.app"

  zap trash: [
    "~/Library/Application Support/local.still.screen-lock",
    "~/Library/Caches/local.still.screen-lock",
    "~/Library/Preferences/local.still.screen-lock.plist",
    "~/Library/Saved Application State/local.still.screen-lock.savedState",
  ]
end
