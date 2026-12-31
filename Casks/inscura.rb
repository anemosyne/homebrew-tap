cask "inscura" do
  version "1.0.5"
  sha256 "f6e6652f8b01aa0a0849242d65fa0ee91bdb22d139b21955739221cc48a312ad"

  url "https://api.inscura.app/api/v1/download/#{version}/darwin/aarch64?kind=installer&edition=full"
  name "Inscura"
  desc "Movie and TV library manager"
  homepage "https://inscura.app/"

  livecheck do
    url :homepage
    regex(%r{/download/(\d+(?:\.\d+)+)/darwin/aarch64}i)
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma
  container type: :dmg

  app "Inscura.app"

  zap trash: [
    "~/Library/Application Support/app.inscura",
    "~/Library/Caches/app.inscura",
    "~/Library/Preferences/app.inscura.plist",
    "~/Library/Saved Application State/app.inscura.savedState",
  ]
end
