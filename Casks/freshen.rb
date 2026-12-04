cask "freshen" do
  version "0.1.8"
  sha256 "0ec2d892b2ac96bd8e80da9781d3ed9c02e14d7e792229d848da380e607636fb"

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
