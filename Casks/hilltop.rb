cask "hilltop" do
  version "0.9.0"
  sha256 "cde5562ac007ccda49a9c624d00fd2b5d78b2881c4cfa9e8bf7d0bed7eb72233"

  url "https://github.com/marcus/hilltop/releases/download/v0.9.0/Hilltop-0.9.0-macos-arm64.zip"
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
