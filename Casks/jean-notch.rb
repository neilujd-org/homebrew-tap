# Source: packaging/jean-notch.rb in neilujd-org/jean-notch. Edit it there, not in the tap:
# each release fills in version and sha256 and pushes it to neilujd-org/homebrew-tap.
cask "jean-notch" do
  version "1.8.0"
  sha256 "f6413f9c79c289e5e21fb8c2d4d315fcf54717361b0da440a6c4682d97b521ec"

  url "https://github.com/neilujd-org/jean-notch/releases/download/v#{version}/JeanNotch-v#{version}.zip"
  name "JeanNotch"
  desc "Notch panel for Jean sessions"
  homepage "https://github.com/neilujd-org/jean-notch"

  depends_on macos: :sonoma

  app "JeanNotch.app"

  # The app is ad-hoc signed, not notarized: without this, Gatekeeper refuses to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/JeanNotch.app"]
  end

  uninstall quit: "build.jean.notch"

  zap trash: "~/Library/Preferences/build.jean.notch.plist"
end
