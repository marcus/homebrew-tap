cask "hilltop" do
  version "0.8.0"
  sha256 "3842f3bf9f3de60ba027f03bf6b31d46f5f03c1e5b0e78001c8ca2ad6518e5fa"

  url "https://github.com/marcus/hilltop/releases/download/v0.8.0/Hilltop-0.8.0-macos-arm64.zip"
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
