cask "metrolist" do
  arch arm: "arm64", intel: "x64"

  version "14.1.0"
  sha256 arm:   "add45f6e798421b6f91aa87a413fae4b836b287d4e4087982772a22bf2c88fc2",
         intel: "3223fc39446538b9e481487edc646f5cf177482c42cdf19d34db97429fce7f7e"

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
