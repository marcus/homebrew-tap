cask "hilltop" do
  version "0.20.0"
  sha256 "0badf75e3b0054e3c8589b0878d1ded567b1fc8190d891656841aecd579f6e5a"

  url "https://github.com/marcus/hilltop/releases/download/v0.20.0/Hilltop-0.20.0-macos-arm64.zip"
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
