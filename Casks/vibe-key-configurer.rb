cask "vibe-key-configurer" do
  version "0.1.0"
  sha256 "2dffe51669a26aacfddfa339c75b18946d77fbc83217ac4ca4ad10a94fb81422"

  url "https://github.com/blue1st/VibeKey-Configurer/releases/download/v#{version}/VibeKey.Configurer_0.1.0_universal.dmg"
  name "VibeKey Configurer"
  desc "Open-source local configurator, resident driver, and AI Hooks LED controller for Ulanzi AU05 Vibe Key"
  homepage "https://github.com/blue1st/VibeKey-Configurer"

  depends_on macos: ">= :monterey"

  app "VibeKey Configurer.app"

  caveats <<~EOS
    VibeKey Configurer is not notarized. If macOS blocks it from running, execute:
      xattr -cr "/Applications/VibeKey Configurer.app"
  EOS

  zap trash: [
    "~/Library/Application Support/dev.local.vibekey-configurer",
    "~/Library/Preferences/dev.local.vibekey-configurer.plist",
    "~/Library/Saved Application State/dev.local.vibekey-configurer.savedState",
  ]
end
