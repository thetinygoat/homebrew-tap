cask "octal" do
  version "0.1.3"
  sha256 "18749f4ef2909d9f08bec7f456584b220ae1ec47518680e70c74dfa93ee7b61b"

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

  uninstall quit: "dev.thetinygoat.octal"

  zap script: {
        executable:   "/bin/sh",
        args:         ["-c", "[ -x '#{appdir}/Octal.app/Contents/MacOS/Octal' ] && " \
                             "'#{appdir}/Octal.app/Contents/MacOS/Octal' --unregister-helper; true"],
        must_succeed: false,
      },
      trash:  "~/Library/Preferences/dev.thetinygoat.octal.plist"
end
