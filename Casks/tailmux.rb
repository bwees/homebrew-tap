cask "tailmux" do
  # renovate: tag=mac-v2.2.0.1
  version "2.2.0.1"
  sha256 "7ecc84821c6cf839709d7b554b45bae39f75de6a0b521587fb867d74e50a3fd7"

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

  app "tailmux.app"
  binary "#{appdir}/tailmux.app/Contents/MacOS/tailmux"

  uninstall quit: "com.github.growlyx.tailmux.bar"

  # Not in uninstall: Homebrew also runs that on an upgrade, which must not remove the daemon.
  zap launchctl: "com.github.growlyx.tailmux",
      delete:    "/Library/LaunchDaemons/com.github.growlyx.tailmux.plist",
      trash:     "~/Library/Preferences/com.github.growlyx.tailmux.bar.plist"
end
