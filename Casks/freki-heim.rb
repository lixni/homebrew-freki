cask "freki-heim" do
  version "0.1.0"
  sha256 "8fc8e553180afed8de99388e13e77a91e4597eace7d50467103de0e634746bfb"

  url "https://github.com/lixni/freki-releases/releases/download/freki-heim-v#{version}/freki-heim-macos-universal.app.zip"
  name "Freki Heim"
  desc "Native macOS home for Freki sessions, board and paired companion devices"
  homepage "https://github.com/lixni/Freki.Heim"

  depends_on macos: :sonoma
  depends_on formula: "lixni/freki/freki"

  app "Freki Heim.app"

  # Ad-hoc signed, not notarized: without this Gatekeeper refuses to
  # open an app downloaded by Homebrew.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Freki Heim.app"]
  end

  zap trash: [
    "~/Library/Application Support/FrekiHeim",
    "~/Library/Preferences/dev.freki.heim.plist",
    "~/Library/Saved Application State/dev.freki.heim.savedState",
  ]
end
