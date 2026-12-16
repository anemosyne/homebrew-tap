cask "inscura" do
  version "1.0.4"
  sha256 "fbec8262fc30078f726e6059b2430fa63de48da6d516b96ac36772f9b3b0bfb9"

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
