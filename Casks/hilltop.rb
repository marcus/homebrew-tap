cask "hilltop" do
  version "0.3.0"
  sha256 "34a5c5a7de63ce220103114358928bdece9a6864a96888a2cab484ecd48b3e25"

  url "https://github.com/marcus/hilltop/releases/download/v0.3.0/Hilltop-0.3.0-macos-arm64.zip"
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
