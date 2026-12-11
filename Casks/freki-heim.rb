cask "freki-heim" do
  version "0.1.1"
  sha256 "d0eba03f83a88c49f097f678322f408769d609a7cd187f741128eb8eeacf47e4"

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
