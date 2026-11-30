cask "duodisplay" do
  version "1.3"
  sha256 "21dff8e51e630c711eb1e356203cc03833e154f6a8f6c12a29996d325c74d07e"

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
