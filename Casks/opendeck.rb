cask "opendeck" do
  arch arm: "aarch64", intel: "x64"

  version "2.14.3"
  sha256 arm:   "7f983903b70b09adfc6d5640f087ae85bd67c25e3e56a98e7d1487b050886c99",
         intel: "583eb8386c1302d4a7c9ba93d2303ba8f193ca109908d305a0ec7355385ad349"

  url "https://github.com/nekename/OpenDeck/releases/download/v#{version}/OpenDeck_#{version}_#{arch}.dmg"
  name "OpenDeck"
  desc "Stream Deck software with support for Elgato plugins"
  homepage "https://github.com/nekename/OpenDeck"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "OpenDeck.app"

  zap trash: [
    "~/Library/Application Support/com.amansprojects.opendeck",
    "~/Library/Application Support/opendeck",
    "~/Library/Caches/opendeck",
    "~/Library/LaunchAgents/OpenDeck.plist",
    "~/Library/Logs/opendeck",
    "~/Library/Preferences/opendeck.plist",
    "~/Library/WebKit/opendeck",
  ]

  caveats <<~EOS
    OpenDeck is not notarized by Apple. On first launch, allow it in
    System Settings > Privacy & Security > Open Anyway.

    Plugins built only for Windows need Wine.
  EOS
end
