cask "hilltop" do
  version "0.17.0"
  sha256 "6830b64c6f505f8c2e4a2227e38d3ecbc1ede3249fd426ca97ac2cdcf6acd613"

  url "https://github.com/marcus/hilltop/releases/download/v0.17.0/Hilltop-0.17.0-macos-arm64.zip"
  name "Hilltop"
  desc "Chat for people and their agents"
  homepage "https://hilltop.opentangle.com/"

  # Hilltop updates itself, with or without Homebrew.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hilltop.app"
  binary "#{appdir}/Hilltop.app/Contents/Helpers/hilltop"
end
