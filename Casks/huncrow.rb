cask "huncrow" do
  version "0.10.2"
  sha256 "215b3c8b201b3cb8107d847b5b87b063972f0f92b5c06fc7c3b6e06bf4119f02"

  url "https://github.com/Licoy/huncrow/releases/download/v#{version}/huncrow-#{version}-arm64.dmg"
  name "Huncrow"
  desc "Native code editor written in Go"
  homepage "https://github.com/Licoy/huncrow"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Huncrow.app"

  zap trash: [
    "~/Library/Application Support/com.huncrow.app",
    "~/Library/Caches/com.huncrow.app",
    "~/Library/Preferences/com.huncrow.app.plist",
    "~/Library/Saved Application State/com.huncrow.app.savedState",
  ]
end
