cask "hilltop" do
  version "0.5.0"
  sha256 "76310a4759869450e4da109bf5c4a7df9c8e8026933c37f264f2763c7e695373"

  url "https://github.com/marcus/hilltop/releases/download/v0.5.0/Hilltop-0.5.0-macos-arm64.zip"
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
