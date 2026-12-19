cask "hilltop" do
  version "0.13.2"
  sha256 "d4945432c903e4d9069dcb3eab5414981109dd0fbb6b3427d471d3bcb3ada906"

  url "https://github.com/marcus/hilltop/releases/download/v0.13.2/Hilltop-0.13.2-macos-arm64.zip"
  name "Hilltop"
  desc "Private conversations between people and project agents"
  homepage "https://hilltop.opentangle.com/"

  # Hilltop updates itself, with or without Homebrew.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Hilltop.app"
  binary "#{appdir}/Hilltop.app/Contents/Helpers/hilltop"
end
