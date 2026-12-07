cask "vetro-host@beta" do
  version "1.0.0-beta.1"
  sha256 "2d5a12943e27f2ac2a7c2c52a960e00c92f7a4f60e2a5922158acc0fd3227b95"

  url "https://github.com/comonadhq/vetro/releases/download/v#{version}/VetroHost-#{version}.dmg",
      verified: "github.com/comonadhq/vetro/"
  name "Vetro Host"
  desc "End-to-end encrypted macOS host for Vetro remote control"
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
