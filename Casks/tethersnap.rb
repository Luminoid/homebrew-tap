cask "tethersnap" do
  version "0.4.0"
  sha256 "b6536f95c0f72626f3c7068b1d4e88dae888a719bd2efd2f8d76c2d6664d1e70"

  url "https://github.com/Luminoid/Tethersnap/releases/download/#{version}/Tethersnap-#{version}.dmg"
  name "Tethersnap"
  desc "Export photos and videos from game consoles, cameras, and drives"
  homepage "https://github.com/Luminoid/Tethersnap"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Tethersnap.app"

  zap trash: [
    "~/Library/Logs/Tethersnap",
    "~/Library/Preferences/dev.luminoid.Tethersnap.plist",
  ]
end
