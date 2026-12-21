cask "vleer" do
  version "0.4.0"
  sha256 "b6b3b3a3c9d2bf85132d97de504ea0005ace2d12d77d6e85ac866b57bd5b35b4"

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
