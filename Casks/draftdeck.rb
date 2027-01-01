cask "draftdeck" do
  version "0.1.2"
  sha256 "0e36c913c5450c54e937e4e4123051fa8d9bb14104cbf83e737f3ee1800d0066"

  url "https://github.com/blue1st/draftdeck/releases/download/v#{version}/DraftDeck_0.1.2_universal.dmg"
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
