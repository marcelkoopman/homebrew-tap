cask "freshen" do
  version "0.1.14"
  sha256 "4ad87614514bf473235c1efde7ab011d54171f5d58d0233b30fd3734b8eb2419"

  url "https://github.com/marcelkoopman/freshen-releases/releases/download/freshen-v#{version}/freshen-#{version}.dmg"
  name "Freshen"
  desc "Check and install Mac app updates"
  homepage "https://heronlabs.app"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Freshen.app"

  uninstall quit: "app.heronlabs.heron-labs-app-updater"

  zap trash: "~/Library/Preferences/app.heronlabs.heron-labs-app-updater.plist"
end
