cask "rufusadvanced" do
  version "1.3.0"
  sha256 "5060ff07a7f2fddeb115c97abde41c53bdc3161e868eb33128b18b60f687cb96"

  url "https://github.com/Hashim1999164/rufusForMac/releases/download/v#{version}/rufusForMac-#{version}-macOS.dmg"
  name "rufusForMac"
  desc "Simple Rufus for Mac with built-in NTFS, OS downloads, and full Rufus options"
  homepage "https://github.com/Hashim1999164/rufusForMac"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "rufusForMac.app"
  binary "#{appdir}/rufusForMac.app/Contents/MacOS/rufusadv-helper", target: "rufusadv"

  # The app is ad-hoc signed, not notarized: clear the download quarantine so it opens normally.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/rufusForMac.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Caches/RufusAdvanced",
    "~/Library/Logs/RufusAdvanced",
    "~/Library/Preferences/io.github.hashim1999164.rufusadvanced.plist",
    "~/Library/Saved Application State/io.github.hashim1999164.rufusadvanced.savedState",
  ]

  caveats <<~EOS
    rufusForMac asks for your password when it writes to a drive (Apple's authopen).
    Downloaded images are kept in ~/Downloads/RufusAdvanced unless you choose another folder.
    Command line: rufusadv help
  EOS
end
