cask "freshen" do
  version "0.1.0"
  sha256 "e8a5866c38e61e94587fa4a4dceffb595d39b4fe422a1a199f80f3a8d05861d7"

  url "https://github.com/marcelkoopman/freshen-releases/releases/download/freshen-v#{version}/freshen-#{version}.dmg"
  name "Freshen"
  desc "Check and install Mac app updates"
  homepage "https://heronlabs.app"

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Freshen.app"

  uninstall quit: "app.heronlabs.heron-labs-app-updater"

  zap trash: "~/Library/Preferences/app.heronlabs.heron-labs-app-updater.plist"
end
