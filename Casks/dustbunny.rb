cask "dustbunny" do
  version "2.1.0"
  sha256 "c0b0194f95d0d64465e1953ac4d08db00e58566f0f131af8faa8e55e6def8bad"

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

  zap trash: [
    "~/Library/Application Support/Dustbunny",
    "~/Library/Preferences/com.oguzsabitay.dustbunny.plist",
  ]
end
