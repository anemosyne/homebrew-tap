cask "vleer" do
  version "0.3.0"
  sha256 "a3a286f6368de8b10978979c603c2c8352dc8f61d5c1e859c694ec95dca988f7"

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
