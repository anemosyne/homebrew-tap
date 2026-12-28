cask "openasr-desktop" do
  version "0.2.3"
  sha256 "bd5f8df9179894c15e796058346c14795352dfc9d611c59694d4c2182a037d68"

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
