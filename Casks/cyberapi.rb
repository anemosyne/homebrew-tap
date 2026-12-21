cask "cyberapi" do
  version "0.9.0"
  sha256 "6fc58b8a9926b6b61decdf6dffad85ac2e93e763cc89201412200f541384b072"

  url "https://github.com/vicanso/cyberapi/releases/download/v#{version}/cyberapi-#{version}-aarch64-apple-darwin.dmg"
  name "CyberAPI"
  desc "API development and testing tool"
  homepage "https://github.com/vicanso/cyberapi"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "CyberAPI.app"

  zap trash: [
    "~/Library/Application Support/com.bigtree.cyberapi",
    "~/Library/Caches/com.bigtree.cyberapi",
    "~/Library/Preferences/com.bigtree.cyberapi.plist",
    "~/Library/Saved Application State/com.bigtree.cyberapi.savedState",
  ]
end
