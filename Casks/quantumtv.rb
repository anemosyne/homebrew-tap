cask "quantumtv" do
  version "0.8.1"
  sha256 "46e8341a9f411edde735ab3eaf8be818362c95d80a78c021c3774b9b7a01ba22"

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
