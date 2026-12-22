cask "vibe-key-configurer" do
  version "0.1.3"
  sha256 "ecd4f96b5f0a1cffe9aed8ee34751b2b5a135a241cd7f85920bdcf361ff6e890"

  url "https://github.com/blue1st/VibeKey-Configurer/releases/download/v#{version}/VibeKey.Configurer_0.1.3_universal.dmg"
  name "VibeKey Configurer"
  desc "Open-source local configurator, resident driver, and AI Hooks LED controller for Ulanzi AU05 Vibe Key"
  homepage "https://github.com/blue1st/VibeKey-Configurer"

  depends_on macos: :monterey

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
