cask "vleer" do
  version "0.4.1"
  sha256 "5b226bc6c384f90cfb2d2a5911b77beeb10b9c1ac0c34f21fa5fc915bc409c87"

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
