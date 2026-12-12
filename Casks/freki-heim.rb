cask "freki-heim" do
  version "0.2.1"
  sha256 "ee8d82469f80e3f426bd31104b74c9f7fc40474ed4f1f0954545f09d372672e4"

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
