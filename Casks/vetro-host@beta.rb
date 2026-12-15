cask "vetro-host@beta" do
  version "1.0.0-rc.3"
  sha256 "cc40ea8c054fac64c5ca4af0e50f74edb9b5a78ad7dbe6e3cc812bc122f76fd0"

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
