cask "remapper" do
  version "0.55"
  sha256 "556a89c560cfb21202cce8de318fafc012fa07f0c16082f09ef9b857088b811f"

  url "https://file.remapper.app/Remapper-#{version}.pkg"
  name "Remapper"
  desc "Remap mouse, keyboard and remote buttons per app"
  homepage "https://remapper.app/"

  livecheck do
    url "https://remapper.app/api/app/v1/version"
    strategy :json do |json|
      json.dig("data", "version")
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  pkg "Remapper-#{version}.pkg"

  uninstall quit:    "local.keysignal.demo",
            pkgutil: "local.keysignal.pkg.app"

  zap trash: [
    "~/Library/Application Support/local.keysignal.demo",
    "~/Library/Caches/local.keysignal.demo",
    "~/Library/Preferences/local.keysignal.demo.plist",
    "~/Library/Saved Application State/local.keysignal.demo.savedState",
  ]
end
