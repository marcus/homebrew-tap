cask "hilltop" do
  version "0.16.1"
  sha256 "1a26a501e32a9dbe135f5fa7653086d1827300fca26c79e831a63a3fc62b4f61"

  url "https://github.com/marcus/hilltop/releases/download/v0.16.1/Hilltop-0.16.1-macos-arm64.zip"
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
