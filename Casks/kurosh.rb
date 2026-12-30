cask "kurosh" do
  version "0.1.1"
  sha256 "a65d9ec11516690c7ade73b56a0fe24108b9a72f2083d5007bc9d9c0f07a6b0e"

  url "https://github.com/blue1st/kurosh/releases/download/v#{version}/Kurosh_0.1.1_universal.dmg"
  name "Kurosh"
  desc "Local-first, safety-guarded infrastructure maintenance workspace for SSH, Kubernetes, GCP, AWS, and Cloudflare"
  homepage "https://github.com/blue1st/kurosh"

  depends_on macos: :monterey

  app "Kurosh.app"

  caveats <<~EOS
    Kurosh is not notarized. If macOS blocks it from running, execute:
      xattr -cr "/Applications/Kurosh.app"

    Your target definitions, playbooks, and session logs live in ~/.kurosh
    and are preserved on uninstall.
  EOS

  zap trash: [
    "~/Library/Application Support/app.kurosh.desktop",
    "~/Library/Caches/app.kurosh.desktop",
    "~/Library/Preferences/app.kurosh.desktop.plist",
    "~/Library/Saved Application State/app.kurosh.desktop.savedState",
  ]
end
