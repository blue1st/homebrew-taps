cask "deskshelf" do
  version "0.1.2"
  sha256 "f1eb8fc7a58bcf344c3294f226c36cb15bd1a8dd58d03ce358f28bb2c607bb11"

  url "https://github.com/blue1st/mac-desk-shelf/releases/download/v#{version}/DeskShelf_#{version}_universal.dmg"
  name "DeskShelf"
  desc "Desktop shelf app for organizing icons, files, folders, and apps on macOS"
  homepage "https://github.com/blue1st/mac-desk-shelf"

  depends_on macos: :ventura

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
