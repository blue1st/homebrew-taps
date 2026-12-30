cask "kurosh" do
  version "0.1.0"
  sha256 "070f82cb84dbe07e5e7809b3fe6af7bf9db9461b55c126e9c19b0cfb0d253dfa"

  url "https://github.com/blue1st/kurosh/releases/download/v#{version}/Kurosh_0.1.0_universal.dmg"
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
