cask "vetro-host@beta" do
  version "1.0.0-rc.15"
  sha256 "dc4948714d1cefa525f71ffc2cabaf74bb63ccb61cd5a68dde7bc4dce1b2a293"

  url "https://github.com/comonadhq/vetro/releases/download/v#{version}/VetroHost-#{version}.dmg",
      verified: "github.com/comonadhq/vetro/"
  name "Vetro for Mac"
  desc "End-to-end encrypted host for Vetro remote control"
  homepage "https://github.com/comonadhq/vetro"

  auto_updates true
  conflicts_with cask: "vetro-host"
  depends_on macos: ">= :golden_gate"

  app "Vetro for Mac.app"

  zap trash: [
    "~/Library/Application Support/uk.co.comonad.vetro.host",
    "~/Library/Application Support/Vetro",
    "~/Library/Application Support/VetroHost",
    "~/Library/Caches/uk.co.comonad.vetro.host",
    "~/Library/Preferences/uk.co.comonad.vetro.host.plist",
  ]
end
