cask "hilltop" do
  version "0.21.0"
  sha256 "4cfb4b2e4aa26fa0db1034dcdc05c91ea93856c9b7a7822625c0a9d2f58b3e2c"

  url "https://github.com/marcus/hilltop/releases/download/v0.21.0/Hilltop-0.21.0-macos-arm64.zip"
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
