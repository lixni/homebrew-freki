cask "freki-heim" do
  version "0.2.2"
  sha256 "e4c39319b9fecfaa510e47ac6b082bf67f2189d89b3c3b90763bd382abe1d347"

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
