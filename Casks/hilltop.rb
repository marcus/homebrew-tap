cask "hilltop" do
  version "0.15.0"
  sha256 "379515f780f9f5ca80ac2eab214a86242ff902a1656d43613945e294ba7c4c14"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.0/Hilltop-0.15.0-macos-arm64.zip"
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
