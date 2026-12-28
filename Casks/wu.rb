cask "wu" do
  version "1.8.1"
  sha256 "76826bba7d6d2c03a200c84249911b9a614e76e2467993510838a6d9e7e6694f"

  url "https://github.com/dstrml/wu/releases/download/v#{version}/Wu-aarch64.dmg"
  name "Wu"
  desc "Native code editor and agent workspace"
  homepage "https://wu.dstrml.org/"

  # 应用内更新器查询的就是 GitHub Releases
  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Wu.app"

  zap trash: [
    "~/Library/Application Support/me.farshed.Wu",
    "~/Library/Caches/me.farshed.Wu",
    "~/Library/Preferences/me.farshed.Wu.plist",
    "~/Library/Saved Application State/me.farshed.Wu.savedState",
  ]
end
