cask "music-toolbox" do
  version "0.7.5"
  sha256 "6ab4d1f4b8f9d4b991762b4d5d7579c3d3c8e88dfe047d29da206799753c70df"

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
