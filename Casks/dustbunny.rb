cask "dustbunny" do
  version "2.4.0"
  sha256 "62aaaed8e3f7df5db9a9ba383b51afb3439f89a984f16fbb7a296c7b46fa1d09"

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
