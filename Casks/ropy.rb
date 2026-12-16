cask "ropy" do
  version "0.7.5"
  sha256 "f24bb8a0caf6862b9f97ef5affc0722e65717f998353843f013c831227dcc005"

  url "https://github.com/weihyo/ropy/releases/download/#{version}/ropy-aarch64-apple-darwin.dmg"
  name "Ropy"
  desc "Clipboard manager written in Rust"
  homepage "https://github.com/weihyo/ropy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Ropy.app"

  zap trash: [
    "~/Library/Application Support/com.ropy.app",
    "~/Library/Caches/com.ropy.app",
    "~/Library/Preferences/com.ropy.app.plist",
    "~/Library/Saved Application State/com.ropy.app.savedState",
  ]
end
