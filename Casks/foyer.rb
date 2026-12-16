cask "foyer" do
  version "1.5.3"
  sha256 "2c66a582988d49f6a54e76e7864c8836b672055ec68097a52cbd861f66823d2b"

  url "https://github.com/pinweb/foyer-releases/releases/download/v#{version}/Foyer-#{version}-macos-arm64.dmg"
  name "Foyer"
  desc "Menu bar manager for local services"
  homepage "https://github.com/pinweb/foyer-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Foyer.app"

  zap trash: [
    "~/Library/Application Support/io.pinweb.foyer",
    "~/Library/Caches/io.pinweb.foyer",
    "~/Library/Preferences/io.pinweb.foyer.plist",
    "~/Library/Saved Application State/io.pinweb.foyer.savedState",
  ]
end
