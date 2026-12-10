cask "duodisplay" do
  version "1.6"
  sha256 "f229067c60fcfa842bc5cf347c2c56104bcabbc2db48fc5255f5dda1f1bcac5a"

  url "https://github.com/LB26121/DuoDisplay/releases/download/v#{version}/DuoDisplay-#{version}.zip"
  name "DuoDisplay"
  desc "Low-latency second display and shared input over Thunderbolt"
  homepage "https://github.com/LB26121/DuoDisplay"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DuoDisplay.app"

  uninstall quit:   "io.github.lb26121.DuoDisplay",
            delete: "/Library/Audio/Plug-Ins/HAL/DuoDisplayMic.driver"

  zap trash: [
    "~/Library/Caches/io.github.lb26121.DuoDisplay",
    "~/Library/HTTPStorages/io.github.lb26121.DuoDisplay",
    "~/Library/Preferences/io.github.lb26121.DuoDisplay.plist",
  ]
end
