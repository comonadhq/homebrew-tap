cask "vetro-host@beta" do
  version "1.0.0-rc.12"
  sha256 "2e2bd6290d3444fc66fb88836cf41f31ba130879a0878c6b68bfd1c980441ee0"

  url "https://github.com/comonadhq/vetro/releases/download/v#{version}/VetroHost-#{version}.dmg",
      verified: "github.com/comonadhq/vetro/"
  name "Vetro for Mac"
  desc "End-to-end encrypted host for Vetro remote control"
  homepage "https://github.com/comonadhq/vetro"

  auto_updates true
  conflicts_with cask: "vetro-host"
  depends_on macos: ">= :golden_gate"

  app "VetroHost.app"

  zap trash: [
    "~/Library/Application Support/uk.co.comonad.vetro.host",
    "~/Library/Application Support/Vetro",
    "~/Library/Application Support/VetroHost",
    "~/Library/Caches/uk.co.comonad.vetro.host",
    "~/Library/Preferences/uk.co.comonad.vetro.host.plist",
  ]
end
