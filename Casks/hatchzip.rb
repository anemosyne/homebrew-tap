cask "hatchzip" do
  version "0.2.0"
  sha256 "2b2c0f76903197f1b8093945f87237b23555ebb9555cd87c71eda9135fc616a2"

  url "https://github.com/xevrion/hatchzip/releases/download/v#{version}/HatchZip-aarch64.dmg"
  name "HatchZip"
  desc "Archive extraction tool"
  homepage "https://github.com/xevrion/hatchzip"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "HatchZip.app"

  zap trash: [
    "~/Library/Application Support/io.github.xevrion.hatchzip",
    "~/Library/Caches/io.github.xevrion.hatchzip",
    "~/Library/Preferences/io.github.xevrion.hatchzip.plist",
    "~/Library/Saved Application State/io.github.xevrion.hatchzip.savedState",
  ]
end
