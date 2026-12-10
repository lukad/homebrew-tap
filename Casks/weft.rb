cask "weft" do
  version "0.4.1"
  sha256 "e31514fb17be13c84c3d14d1ed468163f9ec7b7430adb85d79e303b9ea0666a1"

  url "https://github.com/lukad/weft/releases/download/v#{version}/Weft-#{version}-macos-arm64.dmg"
  name "Weft"
  desc "Fast, friendly waveform viewer"
  homepage "https://weft.fnord.tech/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Weft updates itself, so `brew upgrade` leaves it alone unless --greedy.
  auto_updates true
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
