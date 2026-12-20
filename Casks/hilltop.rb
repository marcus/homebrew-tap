cask "hilltop" do
  version "0.15.4"
  sha256 "e8a7d1e65f32a243ede538306409c801d14f40249d8630facbca0c01530292cf"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.4/Hilltop-0.15.4-macos-arm64.zip"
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
