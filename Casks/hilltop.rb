cask "hilltop" do
  version "0.7.0"
  sha256 "4bca0ce438258afc65de2eb68d020b9d93cefa1f53c90b2168903c09e64cf953"

  url "https://github.com/marcus/hilltop/releases/download/v0.7.0/Hilltop-0.7.0-macos-arm64.zip"
  name "Hilltop"
  desc "Private conversations between people and project agents"
  homepage "https://hilltop.opentangle.com/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hilltop.app"
  binary "#{appdir}/Hilltop.app/Contents/Helpers/hilltop"

  # A non-sealed marker survives missing brew/receipts and custom prefixes.
  # Mark the staged copy before macOS manages the installed application.
  preflight_steps do
    run "/usr/bin/xattr",
        args: ["-w", "com.opentangle.Hilltop.install-channel", "homebrew", "{{staged_path}}/Hilltop.app"],
        sudo: false
  end
end
