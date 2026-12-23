cask "file-studio" do
  version "0.4.0"
  sha256 "927b3c29a57c4eeaf522c15c540b8303ca1a226eabd78c1a8f30f5d64d39e8d8"

  url "https://github.com/Luminoid/FileStudio/releases/download/#{version}/FileStudio-#{version}.dmg"
  name "File Studio"
  desc "Browse files, play and convert media, and edit PDFs"
  homepage "https://github.com/Luminoid/FileStudio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "File Studio.app"

  zap trash: [
    "~/Library/Caches/dev.luminoid.FileStudio",
    "~/Library/Preferences/dev.luminoid.FileStudio.plist",
  ]
end
