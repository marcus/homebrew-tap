cask "hilltop" do
  version "0.4.1"
  sha256 "6551bfcbf33f2a979e6d12250d9d5be5c75b47c6ff1d92f5373ac51e49ca0c24"

  url "https://github.com/marcus/hilltop/releases/download/v0.4.1/Hilltop-0.4.1-macos-arm64.zip"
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
