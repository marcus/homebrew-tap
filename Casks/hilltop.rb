cask "hilltop" do
  version "0.5.1"
  sha256 "0d26281b021dac9082e40d46a17b2f4c3afe8bd5087a71ecb2518d933c107512"

  url "https://github.com/marcus/hilltop/releases/download/v0.5.1/Hilltop-0.5.1-macos-arm64.zip"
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
