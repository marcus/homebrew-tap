cask "hilltop" do
  version "0.15.6"
  sha256 "c86a483e60f12f8a7df4ea503118317f87ac14b19099a001e3f8a795c93becf5"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.6/Hilltop-0.15.6-macos-arm64.zip"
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
