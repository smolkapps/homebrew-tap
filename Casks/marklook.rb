cask "marklook" do
  version "1.1.1"
  sha256 "c73cdb10a017dfd07124c011a15bffdacf191c7609b821a4999ef2d227571b4e"

  url "https://github.com/smolkapps/marklook/releases/download/v#{version}/MarkLook-#{version}.dmg"
  name "MarkLook"
  desc "Fast native Quick Look preview and thumbnail extensions for Markdown"
  homepage "https://smolkapps.com/marklook/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MarkLook.app"

  uninstall quit: "org.smolkin.marklook"

  zap trash: [
    "~/Library/Containers/org.smolkin.marklook",
    "~/Library/Containers/org.smolkin.marklook.preview",
    "~/Library/Containers/org.smolkin.marklook.thumbnail",
    "~/Library/Group Containers/4R42A425CK.org.smolkin.marklook",
    "~/Library/Preferences/org.smolkin.marklook.plist",
  ]

  caveats <<~EOS
    MarkLook installs an Apple Developer ID signed and double-notarized Universal
    macOS app (3.5 MiB DMG download, ~10.2 MiB installed; Apple Silicon + Intel,
    macOS 14.0 Sonoma+) containing MarkLookPreview.appex, MarkLookThumbnail.appex,
    and marklook-cli.

    Open MarkLook.app once after installation so macOS registers the Quick Look
    Preview and Finder Thumbnail extensions. If another Markdown Quick Look
    extension is installed, manage priority in:
      System Settings -> General -> Login Items & Extensions -> Quick Look
  EOS
end
