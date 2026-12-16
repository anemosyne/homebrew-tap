cask "aime" do
  version "0.1.15"
  sha256 "10984eabc86944f94f8ca66de01cd0589ac1fa23d771a0ca9a6f5b8c8aeea660"

  url "https://github.com/zoolapp/aime/releases/download/v#{version}/AIME-#{version}.pkg"
  name "AIME"
  desc "Chinese input method based on librime"
  homepage "https://github.com/zoolapp/aime"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  pkg "AIME-#{version}.pkg"

  uninstall quit:    [
              "app.zool.aime.settings",
              "app.zool.inputmethod.aime",
            ],
            pkgutil: "app.zool.inputmethod.aime.pkg"

  zap trash: [
    "~/Library/Application Support/app.zool.aime.settings",
    "~/Library/Caches/app.zool.aime.settings",
    "~/Library/Preferences/app.zool.aime.settings.plist",
    "~/Library/Saved Application State/app.zool.aime.settings.savedState",
  ]
end
