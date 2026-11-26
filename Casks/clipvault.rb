cask "clipvault" do
  version "2.0.0"
  sha256 "5c5302f49b895dcf23cfbe6bead7a6a92a0367de03740453b85e15f4e1abf2fe"

  url "https://smolkapps.com/clipvault/downloads/ClipVault-#{version}.dmg"
  name "ClipVault"
  desc "Zero-knowledge macOS clipboard vault with Keychain + ChaCha20-Poly1305 encryption"
  homepage "https://smolkapps.com/clipvault/"

  livecheck do
    url "https://smolkapps.com/api/versions/clipvault.json"
    regex(/"latest_version":\s*"(\d+(?:\.\d+)+)"/)
  end

  depends_on macos: :monterey

  app "ClipVault.app"

  zap trash: [
    "~/Library/Application Support/clipboard-manager",
    "~/Library/Preferences/com.smolkapps.clipboard-manager.plist",
  ]

  caveats <<~EOS
    ClipVault installs a ~6.2 MB notarized Universal app (Apple Silicon + Intel, macOS 12+).
    All captured items, previews, OCR text, and thumbnails are encrypted with ChaCha20-Poly1305
    using a vault key stored in your macOS Keychain.

    ClipVault works in copy-only mode out of the box. To enable direct one-keystroke cross-app
    Cmd+V auto-paste, open ClipVault Settings -> Auto-Paste Accessibility -> Grant Access...
  EOS
end
