cask "hilltop" do
  version "0.13.0"
  sha256 "aff534607987c82e65e94a0e156b2a24f1555ebb70af748019dd8ffd385e0b09"

  url "https://github.com/marcus/hilltop/releases/download/v0.13.0/Hilltop-0.13.0-macos-arm64.zip"
  name "Hilltop"
  desc "Private conversations between people and project agents"
  homepage "https://hilltop.opentangle.com/"

  # Hilltop updates itself, with or without Homebrew.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hilltop.app"
  binary "#{appdir}/Hilltop.app/Contents/Helpers/hilltop"
end
