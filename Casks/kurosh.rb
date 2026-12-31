cask "kurosh" do
  version "0.2.3"
  sha256 "fe3773a804e22dd46f75ed6ce67bc273bb79bf38e1d95668fa846af6245d35c0"

  url "https://github.com/blue1st/kurosh/releases/download/v#{version}/Kurosh_0.2.3_aarch64.dmg"
  name "Kurosh"
  desc "Local-first, safety-guarded infrastructure maintenance workspace for SSH, Kubernetes, GCP, AWS, and Cloudflare"
  homepage "https://github.com/blue1st/kurosh"

  depends_on arch: :arm64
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
