cask "stackpin" do
  version "1.2.0"
  sha256 "7245ca0df7668542a66797d7e188e5ec7ff537849f070bcf28dc663873a631c4"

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
    StackPin installs a ~1.5 MB Apple Developer ID signed and double-notarized
    Universal macOS app (Apple Silicon + Intel, macOS 12.3 Monterey+) that works
    without disabling System Integrity Protection (SIP).

    Grant Screen Recording and Accessibility permissions on first launch so
    StackPin can render live hardware-backed ScreenCaptureKit portals and
    track active-window focus transitions.
  EOS
end
