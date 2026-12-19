cask "hilltop" do
  version "0.10.0"
  sha256 "47e5bfadc14ec90aa2169d64289d056c66703f983b256e266724ba02681b1839"

  url "https://github.com/marcus/hilltop/releases/download/v0.10.0/Hilltop-0.10.0-macos-arm64.zip"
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
