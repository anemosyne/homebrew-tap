cask "cyberapi" do
  version "0.8.0"
  sha256 "9fdb4fb0744f924a45df3e547e0e87e62096f70d4acba2399797a452c94c38b7"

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
