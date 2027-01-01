cask "giligili" do
  version "0.2.0"
  sha256 "72ff0decd48bd8680f65dd962b2f2ef406d9c8e0258c6b403b80e15fb35ec5d3"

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
