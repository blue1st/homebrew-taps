cask "draftdeck" do
  version "0.1.3"
  sha256 "11b4fa138fc5bbf316ce2a3516221077e10c4d2b63586e392120bee540823370"

  url "https://github.com/blue1st/draftdeck/releases/download/v#{version}/DraftDeck_0.1.3_universal.dmg"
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
