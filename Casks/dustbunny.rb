cask "dustbunny" do
  version "2.3.0"
  sha256 "e67411e484acfcf80b90a35206f637c656c17033087dfd4fab689cfd629ec1f1"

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
