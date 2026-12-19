cask "hilltop" do
  version "0.11.0"
  sha256 "aa2b145cbc3fccd0db2ed3ecb457abdda37a9bf5628e94c215d282bc9e0d7717"

  url "https://github.com/marcus/hilltop/releases/download/v0.11.0/Hilltop-0.11.0-macos-arm64.zip"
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
