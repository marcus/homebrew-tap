cask "hilltop" do
  version "0.15.1"
  sha256 "f4665c9cc0e1c0ae624eda94a75e2a9afabaf163b8238ca77c943434cc9890d3"

  url "https://github.com/marcus/hilltop/releases/download/v0.15.1/Hilltop-0.15.1-macos-arm64.zip"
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
