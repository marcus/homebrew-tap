cask "hilltop" do
  version "0.15.3"
  sha256 "8daec04f082dc398ea3bbc873c7a6f3948e67c88939abd804922b0fa3be6a027"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.3/Hilltop-0.15.3-macos-arm64.zip"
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
