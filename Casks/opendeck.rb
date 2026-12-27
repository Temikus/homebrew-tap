cask "opendeck" do
  arch arm: "aarch64", intel: "x64"

  version "2.14.4"
  sha256 arm:   "33a32a277ca2feaeb6ec4ada951599d793b856947d005d83ded88339d27a08ec",
         intel: "b91735bb85ab20edd6101a96eb33cfee725fbe94f97ed92e82d74f8654fba57d"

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
