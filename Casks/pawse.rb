cask "pawse" do
  version "0.10.3"
  sha256 "b0261cc31b1fa1f4dfbe689000e3328edbe07032a686782e18ea3872307ae461"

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
