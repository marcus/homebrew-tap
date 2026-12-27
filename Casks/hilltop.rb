cask "hilltop" do
  version "0.16.3"
  sha256 "13518afdf45d6ed3fd7a7a0a4dd0bbf2d6ed6b4d4d43da91b94d80d86717ce96"

  url "https://github.com/marcus/hilltop/releases/download/v0.16.3/Hilltop-0.16.3-macos-arm64.zip"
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
