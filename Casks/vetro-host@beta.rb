cask "vetro-host@beta" do
  version "1.0.0-rc.5"
  sha256 "66c18cee9fa1d8df1daf1c188e8a884fc9326cd5428b07bf043d7099b1387e9a"

  url "https://github.com/comonadhq/vetro/releases/download/v#{version}/VetroHost-#{version}.dmg",
      verified: "github.com/comonadhq/vetro/"
  name "Vetro for Mac"
  desc "End-to-end encrypted host for Vetro remote control"
  homepage "https://github.com/comonadhq/vetro"

  auto_updates true
  conflicts_with cask: "vetro-host"
  depends_on macos: ">= :tahoe"

  app "VetroHost.app"

  zap trash: [
    "~/Library/Application Support/VetroHost",
    "~/Library/Caches/uk.co.comonad.vetro.host",
    "~/Library/Preferences/uk.co.comonad.vetro.host.plist",
  ]
end
