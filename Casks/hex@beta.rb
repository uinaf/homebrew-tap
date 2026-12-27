cask "hex@beta" do
  version "4.0.0-beta.5"
  sha256 "1727351b5d789d4cb14dab3d6f9961b6ec3435ffe73f5eae2b0ded538500f1c6"

  url "https://anoma.ly/release/hex/files/#{sha256}/Hex.dmg"
  name "Blood Hex"
  desc "Local voice dictation, rewritten in Blood"
  homepage "https://anoma.ly/hex/blood/"

  livecheck do
    skip "Updates itself from the beta channel"
  end

  auto_updates true
  conflicts_with cask: [
    "anomaly-hex",
    "anomalyco/tap/hex",
  ]
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Hex.app"
  binary "#{appdir}/Hex.app/Contents/MacOS/blood-hex"

  uninstall quit: "anomaly.hex"
end
