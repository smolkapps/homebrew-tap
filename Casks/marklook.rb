cask "marklook" do
  version "1.1.0"
  sha256 "0ac121e96cdc3da7b284e7f9af9f53503b44aad9ef231d516527639c892f35f6"

  url "https://github.com/smolkapps/marklook/releases/download/v#{version}/MarkLook-#{version}.dmg"
  name "MarkLook"
  desc "Fast native Quick Look preview and thumbnail extensions for Markdown"
  homepage "https://smolkapps.com/marklook/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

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
    MarkLook installs a 3.4 MiB Apple Developer ID signed and notarized Universal
    macOS app (Apple Silicon + Intel, macOS 14.0 Sonoma+) containing both
    MarkLookPreview.appex and MarkLookThumbnail.appex.

    Open MarkLook.app once after installation so macOS registers the Quick Look
    Preview and Finder Thumbnail extensions. If another Markdown Quick Look
    extension is installed, manage priority in:
      System Settings -> General -> Login Items & Extensions -> Quick Look
  EOS
end
