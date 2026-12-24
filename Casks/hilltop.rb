cask "hilltop" do
  version "0.15.8"
  sha256 "bf5c11d7c61e53a01f796613354aa708511feffe6a4a79164c795bb76db46f02"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.8/Hilltop-0.15.8-macos-arm64.zip"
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
