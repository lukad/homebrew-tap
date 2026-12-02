cask "weft" do
  version "0.1.0"
  sha256 "676f83259063f34b4a40cdee728d8cf31df897bff2d7c94c0f287c93f62cd3c6"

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
