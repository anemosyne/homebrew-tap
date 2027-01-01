cask "ayugram" do
  version "7.6.0"
  sha256 "e391bef031695c5c015a5a35016e93835a30e5220900b3f15c2cf788879b67ea"

  url "https://github.com/AyuGram/AyuGramDesktop/releases/download/v#{version}/AyuGram.dmg"
  name "AyuGram"
  desc "Telegram client with ghost mode and deleted message history"
  homepage "https://github.com/AyuGram/AyuGramDesktop"

  # 官方文档：macOS 版从 GitHub Releases 下载。
  # homebrew/cask 的同名 cask 因 adhoc 签名过不了 Gatekeeper 已被禁用，这里接手。
  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AyuGram.app"

  zap trash: [
    "~/Library/Application Support/AyuGram Desktop",
    "~/Library/Saved Application State/one.ayugram.AyuGramDesktop.savedState",
  ]
end
