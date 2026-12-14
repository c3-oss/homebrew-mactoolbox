cask "mactoolbox" do
  version "0.3.0"
  sha256 "409aa98c66160641f78e2c41f5e17a5ca8c4aa012b7b696dbeef62ae348f5059"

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
