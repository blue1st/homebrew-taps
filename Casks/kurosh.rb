cask "kurosh" do
  version "0.1.4"
  sha256 "7a6addce1150435078935992888da00ca1c01151405b47f96d0b75d700dde3fb"

  url "https://github.com/blue1st/kurosh/releases/download/v#{version}/Kurosh_0.1.4_aarch64.dmg"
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
