cask "ifloat" do
  version "1.0.4"
  sha256 "cea8b02b45ce8720cdbef33c4f8ef60082f4024a9635db672f2dfad7ed8ce10e"

  url "https://ifloat.app/ifloat/artifacts/#{version}/iFloat-#{version}.dmg"
  name "iFloat"
  desc "Picture-in-picture and floating window utility"
  homepage "https://ifloat.app/"

  livecheck do
    url "https://ifloat.app/ifloat/stable/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  # 上游要求 macOS 15.2 或更高版本。
  depends_on macos: :sequoia

  app "iFloat.app"

  zap trash: [
    "~/Library/Application Support/app.ifloat",
    "~/Library/Caches/app.ifloat",
    "~/Library/Preferences/app.ifloat.plist",
    "~/Library/Saved Application State/app.ifloat.savedState",
  ]
end
