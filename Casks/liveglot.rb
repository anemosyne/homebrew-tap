cask "liveglot" do
  version "0.9.2"
  sha256 "83c0bcf2ce6a2b49311908e377f79c5a46bfc45eee8f26803e80b4244b525799"

  url "https://download.liveglot.app/updates/liveglot-#{version}-darwin-arm64.tar.gz"
  name "Liveglot"
  desc "Low-latency live captions, translation and dubbing"
  homepage "https://liveglot.app/"

  # 应用内更新清单
  livecheck do
    url "https://download.liveglot.app/updates/update-darwin-arm64.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Liveglot.app"

  zap trash: [
    "~/Library/Application Support/com.richcalls.liveglot",
    "~/Library/Caches/com.richcalls.liveglot",
    "~/Library/Preferences/com.richcalls.liveglot.plist",
    "~/Library/Saved Application State/com.richcalls.liveglot.savedState",
  ]
end
