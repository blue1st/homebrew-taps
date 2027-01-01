cask "draftdeck" do
  version "0.1.1"
  sha256 "8a91e06439293aa7d9e49d2202ba2c270538012aec3c6231edb887e168cfefef"

  url "https://github.com/blue1st/draftdeck/releases/download/v#{version}/DraftDeck_0.1.1_universal.dmg"
  name "DraftDeck"
  desc "Ultra-wide, touch-friendly Markdown writing deck with built-in mobile web browser"
  homepage "https://github.com/blue1st/draftdeck"

  depends_on macos: :ventura

  app "DraftDeck.app"

  caveats <<~EOS
    DraftDeck is not notarized. If macOS blocks it from running, execute:
      xattr -cr "/Applications/DraftDeck.app"
  EOS

  zap trash: [
    "~/Library/Application Support/dev.draftdeck.desktop",
    "~/Library/Caches/dev.draftdeck.desktop",
    "~/Library/Preferences/dev.draftdeck.desktop.plist",
    "~/Library/Saved Application State/dev.draftdeck.desktop.savedState",
  ]
end
