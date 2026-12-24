cask "hilltop" do
  version "0.15.9"
  sha256 "7044cf4d6d25e529e0d6db6aa3213a11ad98b3d8aa33385fd3f812989c99b06b"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.9/Hilltop-0.15.9-macos-arm64.zip"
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
