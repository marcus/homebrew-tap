cask "hilltop" do
  version "0.15.5"
  sha256 "585151c07ada6219d0d5e356f33f4fa357c1eec5f10302290b83433fae925969"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.5/Hilltop-0.15.5-macos-arm64.zip"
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
