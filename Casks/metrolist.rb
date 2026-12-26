cask "metrolist" do
  arch arm: "arm64", intel: "x64"

  version "14.2.1"
  sha256 arm:   "9972291ce5a7d166bb6b3ad9c249bc7d6a8720c5e47fb530f97a307982faff5d",
         intel: "b338fe6eee7d7679d44fe1f3fa99cd9ffab9831ef0e037aeb91a551f82864d86"

  url "https://github.com/MetrolistGroup/Metrolist/releases/download/v#{version}/metrolist-desktop-macos-#{arch}-#{version}.dmg"
  name "Metrolist"
  desc "YouTube Music client"
  homepage "https://github.com/MetrolistGroup/Metrolist"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Metrolist.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Metrolist.app"]
  end

  zap trash: [
    "~/Library/Application Support/Metrolist",
    "~/Library/Caches/com.metrolist.desktop",
    "~/Library/HTTPStorages/com.metrolist.desktop",
    "~/Library/HTTPStorages/com.metrolist.desktop.binarycookies",
    "~/Library/Preferences/com.metrolist.composeapp.plist",
    "~/Library/Preferences/com.metrolist.desktop.plist",
  ]
end
