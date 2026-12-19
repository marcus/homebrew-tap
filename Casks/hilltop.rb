cask "hilltop" do
  version "0.12.1"
  sha256 "8c12dbca89fdc5fd8cd13a2c923fc1e5b48e3d4c778ad767d0dfebe88603dd07"

  url "https://github.com/marcus/hilltop/releases/download/v0.12.1/Hilltop-0.12.1-macos-arm64.zip"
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
