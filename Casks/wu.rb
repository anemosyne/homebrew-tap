cask "wu" do
  version "1.7.0"
  sha256 "c690f35d8c9275ae7485f4e8a9ccc2003e7d6bd49c8a80543943b54120614c85"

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
