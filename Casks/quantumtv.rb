cask "quantumtv" do
  version "0.8.0"
  sha256 "c11d2a2645e9f2479e9a6ceb32fb8cf6f41d41ab4b7005fab0926403ecf221ef"

  url "https://github.com/Geon97/QuantumTV/releases/download/v#{version}/QuantumTV_#{version}_aarch64.dmg"
  name "QuantumTV"
  desc "Cross-platform local media aggregation player"
  homepage "https://github.com/Geon97/QuantumTV"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "QuantumTV.app"

  zap trash: [
    "~/Library/Application Support/com.geon.quantumtv",
    "~/Library/Caches/com.geon.quantumtv",
    "~/Library/Preferences/com.geon.quantumtv.plist",
    "~/Library/Saved Application State/com.geon.quantumtv.savedState",
  ]
end
