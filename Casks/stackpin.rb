cask "stackpin" do
  version "1.0.0"
  sha256 "56d1dcb0129b7b15bfd8a1f070a2cbf5ab5094e6b56cf387b15873b70d737d90"

  url "https://smolkapps.com/stackpin/downloads/StackPin-#{version}-Universal.dmg"
  name "StackPin"
  desc "True #1 > #2 > #3 always-on-top window Z-order hierarchy manager for macOS"
  homepage "https://smolkapps.com/stackpin/"

  livecheck do
    url "https://smolkapps.com/api/versions/stackpin.json"
    regex(/"latest_version":\s*"(\d+(?:\.\d+)+)"/)
  end

  depends_on macos: :ventura

  app "StackPin.app"

  zap trash: [
    "~/Library/Application Support/StackPin",
    "~/Library/Preferences/org.smolkin.stackpin.plist",
  ]

  caveats <<~EOS
    StackPin installs a ~2.6 MB Apple Developer ID signed and double-notarized
    Universal macOS app (Apple Silicon + Intel, macOS 13 Ventura+) that works
    without disabling System Integrity Protection (SIP).

    Grant Screen Recording and Accessibility permissions on first launch so
    StackPin can render live hardware-backed ScreenCaptureKit portals and
    track active-window focus transitions.
  EOS
end
