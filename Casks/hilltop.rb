cask "hilltop" do
  version "0.18.0"
  sha256 "8b3d2d6f161fdf0782800ce43d58c373816ed27cc4cea05aeea4f5ee9db1a225"

  url "https://github.com/marcus/hilltop/releases/download/v0.18.0/Hilltop-0.18.0-macos-arm64.zip"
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
