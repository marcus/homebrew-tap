cask "hilltop" do
  version "0.14.0"
  sha256 "944e25c5bb71fb4368df99e4ec76ee7f9433120f23e3eb495aad9afa260ed05d"

  url "https://github.com/marcus/hilltop/releases/download/v0.14.0/Hilltop-0.14.0-macos-arm64.zip"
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
