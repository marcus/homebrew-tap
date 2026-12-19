cask "hilltop" do
  version "0.13.1"
  sha256 "a54c453f71f56b5cea74267470d05ca011318aa53ae45a22433abf70b0c22f6c"

  url "https://github.com/marcus/hilltop/releases/download/v0.13.1/Hilltop-0.13.1-macos-arm64.zip"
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
