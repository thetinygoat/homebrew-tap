cask "octal" do
  version "0.1.1"
  sha256 "437c1af219edf1377c5958247fb43ccf765d61787f339a5fdd63558bc4d96f1c"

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
