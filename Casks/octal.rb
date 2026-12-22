cask "octal" do
  version "0.1.2"
  sha256 "1af60f12900e1638d66e9cb9412f941d8ea5cb4ca3f9d6a500df45cefdadeb30"

  url "https://github.com/thetinygoat/octal/releases/download/v#{version}/Octal-#{version}.dmg"
  name "Octal"
  desc "Keep local agents working with the MacBook lid closed"
  homepage "https://github.com/thetinygoat/octal"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Octal.app"

  uninstall quit:   "dev.thetinygoat.octal",
            script: {
              executable:   "#{appdir}/Octal.app/Contents/MacOS/Octal",
              args:         ["--unregister-helper"],
              must_succeed: false,
            }

  zap trash: "~/Library/Preferences/dev.thetinygoat.octal.plist"
end
