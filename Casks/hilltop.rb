cask "hilltop" do
  version "0.16.0"
  sha256 "f05a9fe3b3c539b1c5e39233e0f6f40d97406a71a23c7a128590db2b0721f414"

  url "https://github.com/marcus/hilltop/releases/download/v0.16.0/Hilltop-0.16.0-macos-arm64.zip"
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
