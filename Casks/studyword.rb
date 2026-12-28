cask "studyword" do
  version "0.4.1"
  sha256 "3f6d00832f67c5cfb4e8478ffd0c1ff6ca2a047eda416c929947b49d079a393a"

  url "https://github.com/Xin-Felix/studyword/releases/download/v#{version}/StudyWord-#{version}-arm64.dmg"
  name "StudyWord"
  desc "Desktop floating widget for Shanbay vocabulary review"
  homepage "https://github.com/Xin-Felix/studyword"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "StudyWord.app"

  zap trash: [
    "~/Library/Application Support/work.huangxin.studyword",
    "~/Library/Caches/work.huangxin.studyword",
    "~/Library/Preferences/work.huangxin.studyword.plist",
    "~/Library/Saved Application State/work.huangxin.studyword.savedState",
  ]
end
