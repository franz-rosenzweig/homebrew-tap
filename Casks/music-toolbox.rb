cask "music-toolbox" do
  version "0.7.6"
  sha256 "6aca7b2339c203239c61a33d216b9c21ee59b03d224ca25cef0a2e580e4e7339"

  url "https://github.com/franz-rosenzweig/music-toolbox/releases/download/v#{version}/MusicToolbox-#{version}-mac.zip"
  name "Music Toolbox"
  desc "Uploads music to a self-hosted library and loads it onto players"
  homepage "https://github.com/franz-rosenzweig/music-toolbox"

  depends_on macos: :tahoe
  depends_on formula: "rsync"

  app "Music Toolbox.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Music Toolbox.app"]
  end
end
