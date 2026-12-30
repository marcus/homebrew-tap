cask "hilltop" do
  version "0.19.0"
  sha256 "6faf6ceae96e653d63e66bdd7df187e21ce81895894d01f9068fbb98babff160"

  url "https://github.com/marcus/hilltop/releases/download/v0.19.0/Hilltop-0.19.0-macos-arm64.zip"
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
