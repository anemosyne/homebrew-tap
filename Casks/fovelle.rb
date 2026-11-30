cask "fovelle" do
  version "1.5.2"
  sha256 "ca09e328102b1d24ac675b92a008b9f15c3ea0e00c98c3f9689a0de73facb9b5"

  url "https://github.com/inostarlin-passion/Fovelle/releases/download/v#{version}/Fovelle-v#{version}-macOS-universal.zip"
  name "Fovelle"
  desc "Minimal image viewer"
  homepage "https://github.com/inostarlin-passion/Fovelle"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Fovelle.app"

  zap trash: [
    "~/Library/Application Support/io.github.inostarlin-passion.Fovelle",
    "~/Library/Caches/io.github.inostarlin-passion.Fovelle",
    "~/Library/Preferences/io.github.inostarlin-passion.Fovelle.plist",
    "~/Library/Saved Application State/io.github.inostarlin-passion.Fovelle.savedState",
  ]
end
