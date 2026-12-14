cask "deskshelf" do
  version "0.1.1"
  sha256 "89c56f072c5bcc70d667411b3d5e11e0106817a4158aaf109f474e36d9a995c6"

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
