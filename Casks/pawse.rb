cask "pawse" do
  version "0.10.1"
  sha256 "9398b32bb5990573bf5679cf6f0a10d39560f276abf54123dcfe99ef64effeae"

  url "https://github.com/popovpsk/pawse/releases/download/v#{version}/Pawse_#{version}_aarch64.dmg"
  name "Pawse"
  desc "Local music player"
  homepage "https://github.com/popovpsk/pawse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Pawse.app"

  zap trash: [
    "~/Library/Application Support/dev.pawse.app",
    "~/Library/Caches/dev.pawse.app",
    "~/Library/Preferences/dev.pawse.app.plist",
    "~/Library/Saved Application State/dev.pawse.app.savedState",
  ]
end
