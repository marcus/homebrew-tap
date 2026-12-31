cask "hilltop" do
  version "0.22.0"
  sha256 "fea2b5b2172c5aa556ed4a4d981a2831a7a45cdc7366f52186c884f02af5c4d7"

  url "https://github.com/marcus/hilltop/releases/download/v0.22.0/Hilltop-0.22.0-macos-arm64.zip"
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
