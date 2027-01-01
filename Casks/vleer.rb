cask "vleer" do
  version "0.4.2"
  sha256 "21a2c5baf2472b620ccaf27dc7b7f1278da9f4482f4fd88d6290d0b53a49a74b"

  url "https://github.com/vleerapp/vleer/releases/download/v#{version}/Vleer-#{version}-aarch64.dmg"
  name "Vleer"
  desc "Music streaming client"
  homepage "https://github.com/vleerapp/vleer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Vleer.app"

  zap trash: [
    "~/Library/Application Support/app.vleerapp.vleer",
    "~/Library/Caches/app.vleerapp.vleer",
    "~/Library/Preferences/app.vleerapp.vleer.plist",
    "~/Library/Saved Application State/app.vleerapp.vleer.savedState",
  ]
end
