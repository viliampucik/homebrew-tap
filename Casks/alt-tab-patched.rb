cask "alt-tab-patched" do
  version "11.12.0"
  sha256 "8337c67e597dfaf340523dd58e537c3aae6bbf5705bdab2ef84cee08973006b8"

  url "https://github.com/viliampucik/homebrew-tap/releases/download/v#{version}/AltTab-#{version}.zip"
  name "AltTab (patched)"
  desc "Unofficial patched build of AltTab"
  homepage "https://github.com/viliampucik/homebrew-tap"

  conflicts_with cask: "alt-tab"
  depends_on macos: :monterey

  app "AltTab.app"

  # Self-signed, not notarized: drop quarantine so Gatekeeper doesn't block launch
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/AltTab.app"], must_succeed: false
  end

  uninstall quit: "com.lwouis.alt-tab-macos"
end
