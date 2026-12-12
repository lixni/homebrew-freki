cask "freki-heim" do
  version "0.2.0"
  sha256 "3d7c6bfa7cee9b309854a5d8546890c1746ae771bf4a1183c9195df34c9604e0"

  url "https://github.com/lixni/freki-releases/releases/download/freki-heim-v#{version}/freki-heim-macos-universal.app.zip"
  name "Freki Heim"
  desc "Native macOS home for Freki sessions, board and paired companion devices"
  homepage "https://github.com/lixni/Freki.Heim"

  depends_on macos: :sonoma
  depends_on formula: "lixni/freki/freki"

  app "Freki Heim.app"

  zap trash: [
    "~/Library/Application Support/FrekiHeim",
    "~/Library/Preferences/dev.freki.heim.plist",
    "~/Library/Saved Application State/dev.freki.heim.savedState",
  ]
end
