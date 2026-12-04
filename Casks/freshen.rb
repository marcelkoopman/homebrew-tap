cask "freshen" do
  version "0.1.9"
  sha256 "9fccf4879310e778df2847328d281b4319177fdbca7971027684301907cf3fa0"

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
