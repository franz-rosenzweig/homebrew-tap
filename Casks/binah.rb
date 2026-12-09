cask "binah" do
  version "0.3.0"
  sha256 "c4c242f25170a486c0df8ffff81eaeb52313209ca21cc72c548b72c7b072befa"

  url "https://github.com/franz-rosenzweig/binah/releases/download/v#{version}/Binah-#{version}-mac.zip"
  name "Binah"
  desc "Daily training for reading closely, reasoning and speaking"
  homepage "https://github.com/franz-rosenzweig/binah"

  depends_on macos: :tahoe

  app "Binah.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Binah.app"]
  end
end
