cask "hilltop" do
  version "0.15.7"
  sha256 "4c5b30be873d0b4c1e4e551735db5434e2932eb8d053cd5a38f9320420cdf60e"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.7/Hilltop-0.15.7-macos-arm64.zip"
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
