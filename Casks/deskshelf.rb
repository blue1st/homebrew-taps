cask "deskshelf" do
  version "0.1.0"
  sha256 "884abb27bb27e4cf29e10d1e56f18d7baaa9b50e812e05ea6e14eb40a08e3396"

  url "https://github.com/blue1st/mac-desk-shelf/releases/download/v#{version}/DeskShelf_#{version}_universal.dmg"
  name "DeskShelf"
  desc "Desktop shelf app for organizing icons, files, folders, and apps on macOS"
  homepage "https://github.com/blue1st/mac-desk-shelf"

  depends_on macos: ">= :ventura"

  app "DeskShelf.app"

  caveats <<~EOS
    DeskShelf is not notarized. If macOS blocks it from running, execute:
      xattr -cr "/Applications/DeskShelf.app"

    If you evacuated Desktop items into ~/.DeskShelfVault, restore them
    from the menu bar ("退避中のデスクトップ項目をすべて戻す") before uninstalling.
  EOS

  zap trash: [
    "~/Library/Application Support/DeskShelf",
    "~/Library/LaunchAgents/com.deskshelf.desktop.agent.plist",
    "~/Library/Preferences/com.deskshelf.desktop.plist",
  ]
end
