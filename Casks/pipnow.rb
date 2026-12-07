cask "pipnow" do
  version "1.0.10,449"
  sha256 "ef17393ca38dd3efe504ab0c895484d5fd09489c61528876a4d032ce7549228b"

  url "https://dl.pipnow.app/PipNow-#{version.csv.first}-b#{version.csv.second}.dmg"
  name "PipNow"
  desc "Pin any window as a floating picture-in-picture view"
  homepage "https://pipnow.app/"

  # 应用内更新清单
  livecheck do
    url "https://dl.pipnow.app/v1.json"
    strategy :json do |json|
      "#{json["shortVersion"]},#{json["build"]}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "PipNow.app"

  zap trash: [
    "~/Library/Application Support/app.eurekakit.pipnow",
    "~/Library/Caches/app.eurekakit.pipnow",
    "~/Library/Preferences/app.eurekakit.pipnow.plist",
    "~/Library/Saved Application State/app.eurekakit.pipnow.savedState",
  ]
end
