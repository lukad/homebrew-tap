cask "weft" do
  version "0.1.1"
  sha256 "1e34845c445bd98607bc0eb98f66300ab55fecf85b99720c432e56828703edaa"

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
