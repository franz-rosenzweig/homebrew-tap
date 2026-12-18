cask "metrolist" do
  arch arm: "arm64", intel: "x64"

  version "14.2.0"
  sha256 arm:   "ac68590bf52ebdcab1b1d961eff6a63397be4455767206de3a08de17c0a348ce",
         intel: "b2cecf5de856604d70c8d563570058955a8918b90730424d7bf9125cda13ef26"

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
