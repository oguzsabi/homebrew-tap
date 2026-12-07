cask "dustbunny" do
  version "2.0.4"
  sha256 "87f7e5cdea00002499a4a338d845b24527eda46a329634a31b16510873aef568"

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

  zap trash: [
    "~/Library/Application Support/Dustbunny",
    "~/Library/Preferences/com.oguzsabitay.dustbunny.plist",
  ]
end
