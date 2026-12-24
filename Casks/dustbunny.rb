cask "dustbunny" do
  version "2.7.2"
  sha256 "20f499d48ec64a0350273cf9c6060645e4cf3e0bb55b9b1c860c70f9322a3d97"

  url "https://github.com/oguzsabi/Dustbunny/releases/download/v#{version}/Dustbunny-#{version}.dmg"
  name "Dustbunny"
  desc "Cleaner that moves only what you pick to the Trash"
  homepage "https://github.com/oguzsabi/Dustbunny"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Dustbunny.app"
  binary "#{appdir}/Dustbunny.app/Contents/MacOS/Dustbunny", target: "dustbunny"

  uninstall launchctl: "com.oguzsabitay.dustbunny.helper"

  zap trash: [
    "/Library/Application Support/Dustbunny",
    "~/Library/Application Support/Dustbunny",
    "~/Library/Preferences/com.oguzsabitay.dustbunny.plist",
  ]
end
