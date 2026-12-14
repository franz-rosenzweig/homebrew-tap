cask "music-toolbox" do
  version "0.7.3"
  sha256 "842a29bde39c9a26209046f9ce9d466ec5d193d39829e635bc9485441d7dbef9"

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
