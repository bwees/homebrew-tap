cask "zulu" do
  # renovate: tag=zulu-v1.24.4
  version "1.24.4"
  sha256 "fa5265318b6aed2a98093fbfb83cb64b68ad536a633efff636d63c7f395bf051"

  url "https://github.com/slop-place/zulu/releases/download/zulu-v#{version}/Zulu.dmg"
  name "Zulu"
  desc "Native Zulip client"
  homepage "https://github.com/slop-place/zulu"

  livecheck do
    url :url
    regex(/^zulu-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Zulu.app"

  zap trash: [
    "~/Library/Application Scripts/com.bwees.zulu",
    "~/Library/Containers/com.bwees.zulu",
  ]
end
