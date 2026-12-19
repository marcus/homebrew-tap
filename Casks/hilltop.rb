cask "hilltop" do
  version "0.12.0"
  sha256 "9b29264ea4d256593f1e93f03927afa47140d22eb7cb7d9eeb39142420afe4ad"

  url "https://github.com/marcus/hilltop/releases/download/v0.12.0/Hilltop-0.12.0-macos-arm64.zip"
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
