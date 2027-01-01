cask "draftdeck" do
  version "0.1.0"
  sha256 "867ce6fcb4821a6003d9696443372d1ab2ee8f4b1d3f7bf6c35062f41fb287ab"

  url "https://github.com/blue1st/draftdeck/releases/download/v#{version}/DraftDeck_0.1.0_universal.dmg"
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
