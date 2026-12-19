cask "vectorlook" do
  version "1.0.0"
  sha256 "c0373ca10c8031ec649dd6984db83ff91d021d01b6fc9b1c15404a175964bc49"

  url "https://github.com/shripalmehta/vectorlook/releases/download/v#{version}/VectorLook-#{version}.zip"
  name "VectorLook"
  desc "Quick Look previews and Finder thumbnails for DXF and CorelDRAW files"
  homepage "https://github.com/shripalmehta/vectorlook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "VectorLook.app"

  uninstall quit: "com.diwalihobby.VectorLook"

  zap trash: [
    "~/Library/Containers/com.diwalihobby.VectorLook.Preview",
    "~/Library/Containers/com.diwalihobby.VectorLook.Thumbnail",
  ]

  caveats <<~EOS
    VectorLook isn't notarized by Apple, so macOS blocks it until you OK it once:

      xattr -dr com.apple.quarantine "#{appdir}/VectorLook.app"
      open "#{appdir}/VectorLook.app"

    (Or open it, then click "Open Anyway" in System Settings > Privacy & Security.)
    Opening it once registers the Quick Look extensions. Then select a .dxf or .cdr
    in Finder and press Space. Repeat this after each upgrade.
  EOS
end
