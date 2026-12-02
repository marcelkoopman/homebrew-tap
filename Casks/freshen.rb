cask "freshen" do
  version "0.1.6"
  sha256 "8e9c6975cad362e44f3d9d176d527cabbe90c76b6416defa954d047288c671a5"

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
