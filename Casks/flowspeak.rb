cask "flowspeak" do
  version "1.4.0"
  sha256 "8e7eda970b352f4b71a392c1ed21040b8e44931e68f9ad7f0083bac984bcd05f"

  url "https://github.com/smolkapps/flowspeak-releases/releases/download/v#{version}/FlowSpeak-#{version}-Universal.dmg"
  name "FlowSpeak"
  desc "Dictation that runs on your own computer"
  homepage "https://smolkapps.com/flowspeak/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "FlowSpeak.app"

  zap trash: [
    "~/Library/Application Support/FlowSpeak",
    "~/Library/LaunchAgents/org.smolkin.flowspeak.plist",
    "~/Library/Preferences/org.smolkin.flowspeak.plist",
  ]

  caveats <<~EOS
    FlowSpeak takes about 45 MB and downloads a 141 MB speech model the first time you
    open it. If you already have a Whisper model in a common folder, it can use that instead.

    On first launch, allow Microphone and Accessibility. Then hold Ctrl and talk.

    The first 25 dictations are free: https://smolkapps.com/flowspeak/#pricing
  EOS
end
