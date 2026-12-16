cask "ifloat" do
  version "1.0.3"
  sha256 "4f758faf966f70c80243ab76b0e0e876d1ecd675a572e091826b9f81e8b3ea66"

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
