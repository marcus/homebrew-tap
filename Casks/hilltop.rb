cask "hilltop" do
  version "0.15.2"
  sha256 "85fcda9b02704938014e77e2d075001313acef56c87d6ab5240bc7e5c03727d6"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.2/Hilltop-0.15.2-macos-arm64.zip"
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
