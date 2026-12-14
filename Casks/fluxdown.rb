cask "fluxdown" do
  version "0.6.14"
  sha256 "8e53aa8a9aa58d21c14cf1bdc033702251784a604e3bc14168af4ffc4b35d8b4"

  url "https://github.com/zerx-lab/FluxDown/releases/download/v#{version}/FluxDown-#{version}-macos-arm64.dmg"
  name "FluxDown"
  desc "Multi-protocol download manager written in Rust"
  homepage "https://github.com/zerx-lab/FluxDown"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "FluxDown.app"

  zap trash: [
    "~/Library/Application Support/com.fluxdown.app",
    "~/Library/Caches/com.fluxdown.app",
    "~/Library/Preferences/com.fluxdown.app.plist",
    "~/Library/Saved Application State/com.fluxdown.app.savedState",
  ]
end
