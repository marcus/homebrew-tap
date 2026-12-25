cask "hilltop" do
  version "0.16.2"
  sha256 "31edf6b8653c9855c1f411f2941426667dfbd729865bfd431b46dbc5ec3fef03"

  url "https://github.com/marcus/hilltop/releases/download/v0.16.2/Hilltop-0.16.2-macos-arm64.zip"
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
