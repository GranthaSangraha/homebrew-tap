cask "advaita-granthaah" do
  version "1.0.37"
  sha256 "d524c4e780378c8ae5c5a47dfbe1058162ac0258f314051b82a38344a1be74fa"

  url "https://github.com/GranthaSangraha/Advaita-GranthaaH/releases/download/v#{version}/Advaita.GranthaaH_#{version}_universal.dmg"
  name "Advaita GranthaaH"
  desc "Offline Sanskrit Advaita Vedanta study and reading app"
  homepage "https://advaita-granthaah.github.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Advaita GranthaaH.app"

  zap trash: [
    "~/Library/Application Support/AdvaitaGranthaaH",
    "~/Library/Preferences/org.advaita.granthaah.desktop.plist",
    "~/Library/Saved Application State/org.advaita.granthaah.desktop.savedState",
  ]

  caveats <<~EOS
    Advaita GranthaaH is not signed with an Apple Developer ID or notarized.
    If macOS Gatekeeper blocks opening the app, run once:
      xattr -cr "#{appdir}/Advaita GranthaaH.app"
    Or allow it via System Settings -> Privacy & Security -> Open Anyway.
  EOS
end
