cask "mactoolbox" do
  version "0.2.2"
  sha256 "573ddd343f57844ddc2b02761ff521593a812b63b3b04b50579cf36f37d5eb62"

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
