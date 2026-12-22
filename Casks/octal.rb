cask "octal" do
  version "0.1.0"
  sha256 "e182bd5192dd15ab1b144a8089736f030ff0edb71a9d26e8e79cfbd0625e15e6"

  url "https://github.com/thetinygoat/octal/releases/download/v#{version}/Octal-#{version}.dmg"
  name "Octal"
  desc "Keep local agents working with the MacBook lid closed"
  homepage "https://github.com/thetinygoat/octal"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Octal.app"

  uninstall launchctl: "dev.thetinygoat.octal.helper",
            quit:      "dev.thetinygoat.octal"

  zap trash: "~/Library/Preferences/dev.thetinygoat.octal.plist"
end
