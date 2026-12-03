cask "weft" do
  version "0.1.2"
  sha256 "db38c173af74fa26e3c98bdfd0c530f2a33b89cfdfa1ca11e8fc03cb169390a5"

  url "https://github.com/lukad/weft/releases/download/v#{version}/Weft-#{version}-macos-arm64.dmg"
  name "Weft"
  desc "Fast, friendly waveform viewer"
  homepage "https://github.com/lukad/weft"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64

  app "Weft.app"
  binary "#{appdir}/Weft.app/Contents/MacOS/weft"

  zap trash: [
    "~/Library/Application Support/weft",
    "~/Library/Caches/weft",
    "~/Library/Preferences/dev.weft.Weft.plist",
    "~/Library/Saved Application State/dev.weft.Weft.savedState",
  ]
end
