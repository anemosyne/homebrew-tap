cask "filemint" do
  version "1.0.0"
  sha256 "0cce0050539ad815fa661629dbd643c19e20f4b392d2090cee6c55ed5770da6a"

  url "https://github.com/FileMintApp/FileMint/releases/download/v#{version}/FileMint-#{version}.dmg"
  name "FileMint"
  desc "File organizer with project folder templates"
  homepage "https://github.com/FileMintApp/FileMint"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "FileMint.app"

  zap trash: [
    "~/Library/Application Support/io.github.daigua.filemint",
    "~/Library/Caches/io.github.daigua.filemint",
    "~/Library/Preferences/io.github.daigua.filemint.plist",
    "~/Library/Saved Application State/io.github.daigua.filemint.savedState",
  ]
end
