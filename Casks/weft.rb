cask "weft" do
  version "0.2.0"
  sha256 "f36881f78b5dcec0f5cb141471f2957e7503f8f0a5b0f3948c70405d228625d1"

  url "https://github.com/lukad/weft/releases/download/v#{version}/Weft-#{version}-macos-arm64.dmg"
  name "Weft"
  desc "Fast, friendly waveform viewer"
  homepage "https://weft.fnord.tech/"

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
    "~/Library/Preferences/tech.fnord.weft.plist",
    "~/Library/Saved Application State/dev.weft.Weft.savedState",
    "~/Library/Saved Application State/tech.fnord.weft.savedState",
  ]
end
