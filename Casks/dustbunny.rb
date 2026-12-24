cask "dustbunny" do
  version "2.7.0"
  sha256 "d4e06dd6074b97ed15c547ea3b45c45a0cda01ad64be0a046d58571fc46ce9ea"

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
