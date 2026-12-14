cask "mactoolbox" do
  version "0.3.2"
  sha256 "088a260e9eb7b6879992741deb950dc1e5d58c1ed508ca08c23dbc24c1a77c1b"

  url "https://github.com/c3-oss/mactoolbox/releases/download/v#{version}/MacToolbox-#{version}-universal.dmg"
  name "MacToolbox"
  desc "Swiss Army knife for everyday tasks"
  homepage "https://github.com/c3-oss/mactoolbox"

  auto_updates true
  depends_on macos: :sonoma

  app "MacToolbox.app"

  uninstall quit: "dev.mactoolbox.images"

  zap trash: "~/Library/Containers/dev.mactoolbox.images"
end
