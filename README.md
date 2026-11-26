# Smolk Apps Homebrew Tap

Official Homebrew Cask tap for [FlowSpeak](https://smolkapps.com/flowspeak/), local push-to-talk Whisper voice dictation for macOS 12+ (Apple Silicon Metal & Intel AVX2).

## Install

```bash
brew install --cask smolkapps/tap/flowspeak
```

Or tap first:

```bash
brew tap smolkapps/tap
brew install --cask flowspeak
```

## Footprint & Model Reuse

- **App binary:** ~11 MB notarized Universal macOS app (`arm64` + `x86_64`)
- **On-device Whisper model:** ~141 MB default (`ggml-base.en.bin`), or 74 MB to 834 MB multilingual GGML weights for 99 languages
- **Shared GGML reuse:** Automatically detects and reuses compatible existing Whisper `.bin` files already on disk (`~/.cache/whisper.cpp`, MacWhisper, SuperWhisper, VoiceInk, Spokenly, or user-configured folders) without duplicating storage.
