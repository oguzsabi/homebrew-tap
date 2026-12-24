cask "dustbunny" do
  version "2.7.3"
  sha256 "f8cd449212d7c5f3a7cf039b0eab5991ff9e50513b7d1771237b70de149518d4"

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
