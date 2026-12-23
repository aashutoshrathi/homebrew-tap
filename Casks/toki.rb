# Homebrew Cask for Toki.
#
# This file belongs in a tap repo (aashutoshrathi/homebrew-tap) under Casks/toki.rb.
# scripts/update-cask.sh regenerates the version + sha256 after each release.
cask "toki" do
  arch arm: "arm64", intel: "x86_64"

  version "3.4.11"
  # update-cask.sh replaces this after each release
  sha256 arm: "416269a30b3802fba66acbc5d9a284ee9c950e0e1c4ca4c83b6e9039cd79be39", intel: "cb26f07ee0429536026f665877bf44d0373cb5b8db9ed9d14c2d7fa285e9cea6"

  url "https://github.com/aashutoshrathi/toki/releases/download/v#{version}/Toki_#{version}_#{arch}.dmg"
  name "Toki"
  desc "Menu bar companion for AI coding agents and usage"
  homepage "https://github.com/aashutoshrathi/toki"

  depends_on macos: :sonoma

  app "Toki.app"
  binary "#{appdir}/Toki.app/Contents/MacOS/Toki", target: "toki"

  # Homebrew checks the incoming cask's declarations, so both sides must declare the
  # conflict for the mutual exclusion to hold in both install directions.
  conflicts_with cask: "toki-beta"

  # The release DMG is ad-hoc signed and not notarized, so Gatekeeper quarantines it.
  # Strip the quarantine flag on install so the app opens without a right-click-Open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Toki.app"]
  end

  zap trash: [
    "~/.tokenbar",
    "~/.toki",
  ]

  caveats <<~EOS
    Toki is ad-hoc signed and not notarized. If macOS still blocks it, open it once with:
      Right-click Toki in Applications > Open
    or clear quarantine manually:
      xattr -dr com.apple.quarantine /Applications/Toki.app
  EOS
end
