cask "giligili" do
  version "0.1.25"
  sha256 "7b79a02056778f95bdfd75a22ccf28d6628b6421ead6262814522c97d0aeb8f1"

  url "https://github.com/mengdehong/GiliGili/releases/download/v#{version}/giligili-macos-arm64.dmg"
  name "GiliGili"
  desc "Third-party Bilibili desktop client"
  homepage "https://github.com/mengdehong/GiliGili"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "GiliGili.app"

  zap trash: [
    "~/Library/Application Support/io.github.wenmou.giligili",
    "~/Library/Caches/io.github.wenmou.giligili",
    "~/Library/Preferences/io.github.wenmou.giligili.plist",
    "~/Library/Saved Application State/io.github.wenmou.giligili.savedState",
  ]
end
