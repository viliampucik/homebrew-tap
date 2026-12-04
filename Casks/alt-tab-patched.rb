cask "alt-tab-patched" do
  version "11.11.0"
  sha256 "d383f60ce70849f5833d7c3a741bdef0b08fd92519835c6db01c9943a3ae4c4a"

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
