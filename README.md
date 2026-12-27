# Smolk Apps Homebrew Tap

Official Homebrew Cask tap for Smolk Apps macOS desktop utilities:

- **[StackPin](https://smolkapps.com/stackpin/)** — True `#1 > #2 > #3` always-on-top window Z-order hierarchy manager for macOS 12.3+ (zero SIP changes)
- **[MarkLook](https://github.com/smolkapps/marklook)** — Fast native macOS Quick Look Preview and Finder Thumbnail extensions for Markdown (GFM, Obsidian wikilinks/callouts/highlights, zero-JS MathML)
- **[ClipVault](https://smolkapps.com/clipvault/)** — Zero-knowledge macOS clipboard manager encrypted with ChaCha20-Poly1305 and Keychain
- **[FlowSpeak](https://smolkapps.com/flowspeak/)**: hold Ctrl, speak, and the text appears where your cursor is. Runs on your own Mac (macOS 12 or later, Apple Silicon or Intel).

## Install

```bash
brew install --cask smolkapps/tap/stackpin
brew install --cask smolkapps/tap/marklook
brew install --cask smolkapps/tap/clipvault
brew install --cask smolkapps/tap/flowspeak
```

Or tap first:

```bash
brew tap smolkapps/tap
brew install --cask stackpin
```

## Notes

- **StackPin:** ~2.9 MB notarized Universal macOS app (`arm64` + `x86_64`, macOS 12.3+); free single-window pinning or $10 one-time Pro Lifetime for unlimited Z-order stacks and Auto-Pin rules.
- **MarkLook:** ~3.2 MB notarized Universal macOS app (`arm64` + `x86_64`, macOS 14.0+); free and open-source (MIT) Quick Look Preview + Finder Thumbnail extensions for Markdown.
- **FlowSpeak:** about 45 MB, plus a 141 MB speech model that it downloads the first time you open it.
