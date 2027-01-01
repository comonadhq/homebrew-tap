cask "vetro-host" do
  version "1.0.0"
  sha256 "053d8a58ee02fd7e2310af945b12e617d938043971329a83c898fbb54489a857"

  url "https://github.com/comonadhq/vetro/releases/download/v#{version}/VetroHost-#{version}.dmg"
  name "Vetro for Mac"
  desc "End-to-end encrypted host for Vetro remote control"
  homepage "https://github.com/comonadhq/vetro"

  auto_updates true
  conflicts_with cask: "vetro-host@beta"
  depends_on macos: :golden_gate

  app "Vetro for Mac.app"

  zap trash: [
    "~/Library/Application Support/uk.co.comonad.vetro.host",
    "~/Library/Application Support/Vetro",
    "~/Library/Application Support/VetroHost",
    "~/Library/Caches/uk.co.comonad.vetro.host",
    "~/Library/Preferences/uk.co.comonad.vetro.host.plist",
  ]
end
