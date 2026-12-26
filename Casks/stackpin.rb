cask "stackpin" do
  version "1.5.0"
  sha256 "fc9c77da93142fdc6f41bb83250acdc35c01d208e756d553df8742472763144c"

  url "https://smolkapps.com/stackpin/downloads/StackPin-#{version}-Universal.dmg"
  name "StackPin"
  desc "True #1 > #2 > #3 always-on-top window Z-order hierarchy manager for macOS"
  homepage "https://smolkapps.com/stackpin/"

  livecheck do
    url "https://smolkapps.com/api/versions/stackpin.json"
    regex(/"latest_version":\s*"(\d+(?:\.\d+)+)"/)
  end

  depends_on macos: :monterey

  app "StackPin.app"

  uninstall quit: "org.smolkin.stackpin"

  zap trash: [
    "~/Library/Application Support/StackPin",
    "~/Library/Preferences/org.smolkin.stackpin.plist",
  ]

  caveats <<~EOS
    StackPin installs a ~2.3 MB Apple Developer ID signed and double-notarized
    Universal macOS app (Apple Silicon + Intel, macOS 12.3 Monterey+) that works
    without disabling System Integrity Protection (SIP).

    Grant Screen Recording and Accessibility permissions on first launch so
    StackPin can render live hardware-backed ScreenCaptureKit portals and
    track active-window focus transitions.
  EOS
end
