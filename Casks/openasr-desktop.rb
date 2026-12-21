cask "openasr-desktop" do
  version "0.2.2"
  sha256 "9c32e570815eae100cf66b0503ddd22804afa1e5433ad812d230accf287ba40b"

  url "https://github.com/QuintinShaw/openasr/releases/download/desktop-v#{version}/OpenASR-Desktop-#{version}-aarch64.dmg"
  name "OpenASR Desktop"
  desc "Local-first speech-to-text with no cloud or telemetry"
  homepage "https://github.com/QuintinShaw/openasr"

  # 同仓库还发 CLI（v*），只认 desktop-v* 标签
  livecheck do
    url :url
    regex(/^desktop[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on :macos

  app "OpenASR Desktop.app"

  zap trash: [
    "~/Library/Application Support/dev.openasr.desktop",
    "~/Library/Caches/dev.openasr.desktop",
    "~/Library/Preferences/dev.openasr.desktop.plist",
    "~/Library/Saved Application State/dev.openasr.desktop.savedState",
  ]
end
