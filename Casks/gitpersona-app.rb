# Homebrew cask for the GitPersona desktop app (macOS, Apple Silicon).
# Install: brew install --cask gitpersona87/tap/gitpersona-app
#
# The app updates itself (Tauri updater), so `auto_updates true` keeps
# `brew upgrade` from fighting it. Refresh `version` + `sha256` per release:
#   sha256 of GitPersona_<version>_aarch64.dmg from gitpersona-releases.

cask "gitpersona-app" do
  version "1.5.0"
  sha256 "c0255fe2c243835ecd4be2dda4ea241a8ff4972caa058782b361b4680595cb81"

  url "https://github.com/gitpersona87/gitpersona-releases/releases/download/v#{version}/GitPersona_#{version}_aarch64.dmg",
      verified: "github.com/gitpersona87/gitpersona-releases/"
  name "GitPersona"
  desc "Manage and switch Git identities"
  homepage "https://gitpersona.dev/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64

  app "GitPersona.app"

  # The app is ad-hoc signed (not notarized), so Gatekeeper would refuse to open a
  # quarantined copy. Clear the quarantine flag after install.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/GitPersona.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.gitpersona",
    "~/Library/Caches/com.gitpersona",
    "~/Library/Preferences/com.gitpersona.plist",
    "~/Library/Saved Application State/com.gitpersona.savedState",
    "~/Library/WebKit/com.gitpersona",
  ]
end
