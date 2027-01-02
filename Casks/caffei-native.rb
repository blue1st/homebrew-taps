cask "caffei-native" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.16"
  sha256 arm:   "e749583cc1963611fd32f5f228879960ace17f8bf37225d622a5dba980412114",
         intel: "dc48f5e9bd01658beb21c15a23b3edd73bf79c8e8e33ffdb8fc10dd98c58efc1"

  url "https://github.com/blue1st/caffei-native/releases/download/v#{version}/Caffei.Native_#{version}_#{arch}.dmg"
  name "Caffei Native"
  desc "Sleep suppression tool with process monitoring"
  homepage "https://github.com/blue1st/caffei-native"

  app "Caffei Native.app"

  caveats <<~EOS
    Caffei Native is not notarized. If macOS blocks it from running, execute:
      xattr -cr "/Applications/Caffei Native.app"
  EOS

  zap trash: [
    "~/Library/Application Support/com.blue1st.caffei-native",
    "~/Library/Preferences/com.blue1st.caffei-native.plist",
    "~/Library/Saved Application State/com.blue1st.caffei-native.savedState",
  ]
end
