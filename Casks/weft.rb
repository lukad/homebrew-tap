cask "weft" do
  version "0.5.1"
  sha256 "0f627bb9af28e0646c4f754f72f3a547a70965bead302bc8002f0e1f19490e57"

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
