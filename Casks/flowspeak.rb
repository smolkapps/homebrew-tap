cask "flowspeak" do
  version "1.2.2"
  sha256 "05381bd172c4932b52557cfad1a85b6ce5f499103a0e305a893987842bb04aac"

  url "https://github.com/smolkapps/flowspeak-releases/releases/download/v#{version}/FlowSpeak-#{version}-Universal.dmg"
  name "FlowSpeak"
  desc "Local push-to-talk Whisper voice dictation utility"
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
    FlowSpeak installs a ~11 MB Universal app binary and runs Whisper models locally on-device
    (141 MB default ggml-base.en.bin model, or larger multilingual GGML models for 99 languages).
    Existing Whisper GGML .bin weights on disk (~/.cache/whisper.cpp, MacWhisper, SuperWhisper,
    VoiceInk, Spokenly, or custom folders in Models & Engine) are detected and reused automatically.

    Grant Microphone and Accessibility permissions on first launch so Hold-Ctrl push-to-talk
    works across apps.
  EOS
end
