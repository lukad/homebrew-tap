cask "weft" do
  version "0.4.0"
  sha256 "62dbc5ce24acf9c4dbf92bdb73367838e6764406a8d225e9a8965e399b01de74"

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
