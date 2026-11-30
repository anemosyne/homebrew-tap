cask "glide-ai" do
  version "1.1.23"
  sha256 "500d92e676befeed31ceb9749f7e5e42d27d4a2dc2ff8195c7b88ae909593d69"

  url "https://glide-ai.fun/downloads/Glide_v#{version}_arm64.dmg"
  name "Glide"
  name "妙划"
  desc "Mouse and trackpad gesture tool"
  homepage "https://glide-ai.fun/"

  # 与官方 glide（窗口管理器）、glide-browser 不是同一个应用
  livecheck do
    url "https://glide-ai.fun/api/release/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :ventura

  app "Glide.app"

  zap trash: [
    "~/Library/Application Support/com.briskygates.glide",
    "~/Library/Caches/com.briskygates.glide",
    "~/Library/Preferences/com.briskygates.glide.plist",
    "~/Library/Saved Application State/com.briskygates.glide.savedState",
  ]
end
