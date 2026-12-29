cask "tailmux" do
  # renovate: tag=mac-v2.2.0
  version "2.2.0"
  sha256 "0f1531ac6214888d68fe745b1753c09de16379e3687deaf4e1add6b698a89803"

  url "https://github.com/bwees-forks/tailmux/releases/download/mac-v#{version}/Tailmux.dmg"
  name "tailmux"
  desc "Be on many Tailscale tailnets at once"
  homepage "https://github.com/bwees-forks/tailmux"

  livecheck do
    url :url
    regex(/^mac-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "TailmuxBar.app"
  binary "#{appdir}/TailmuxBar.app/Contents/MacOS/tailmux"

  uninstall quit: "com.github.growlyx.tailmux.bar"

  # Not in uninstall: Homebrew also runs that on an upgrade, which must not remove the daemon.
  zap launchctl: "com.github.growlyx.tailmux",
      delete:    "/Library/LaunchDaemons/com.github.growlyx.tailmux.plist",
      trash:     "~/Library/Preferences/com.github.growlyx.tailmux.bar.plist"
end
