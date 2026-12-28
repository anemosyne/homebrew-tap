cask "mind-elixir" do
  version "1.13.0"
  sha256 "0480cf8bfca707934b2484ecfd2eab5d19c3c953b10987bae8aec9160c9572f4"

  url "https://github.com/SSShooter/Mind-Elixir-Desktop-Release/releases/download/v#{version}/Mind.Elixir_#{version}_aarch64.dmg"
  name "Mind Elixir"
  desc "Mind map editor"
  homepage "https://github.com/SSShooter/Mind-Elixir-Desktop-Release"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Mind Elixir.app"

  zap trash: [
    "~/Library/Application Support/com.timerecord.mindelixir",
    "~/Library/Caches/com.timerecord.mindelixir",
    "~/Library/Preferences/com.timerecord.mindelixir.plist",
    "~/Library/Saved Application State/com.timerecord.mindelixir.savedState",
  ]
end
