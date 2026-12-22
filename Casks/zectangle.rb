cask "zectangle" do
  version "2.0.6.1"
  sha256 "75622892a34c916faf1172885f06f50b1f61178dfa2827cf8911f097042ee691"

  url "https://github.com/tomlin256/Rectangle/releases/download/v#{version}/Zectangle-#{version}.zip"
  name "Zectangle"
  desc "Window manager with snap zones, forked from Rectangle"
  homepage "https://github.com/tomlin256/Rectangle"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Zectangle.app"

  uninstall quit: "io.github.tomlin256.zectangle"

  zap trash: [
    "~/Library/Application Support/io.github.tomlin256.zectangle",
    "~/Library/Caches/io.github.tomlin256.zectangle",
    "~/Library/HTTPStorages/io.github.tomlin256.zectangle",
    "~/Library/Preferences/io.github.tomlin256.zectangle.plist",
  ]

  caveats <<~EOS
    Zectangle is a fork of Rectangle by Ryan Hanson, which is based on Spectacle.
    It is not affiliated with or supported by either. Its windows still say Rectangle.

    It is self-signed, not notarized, so macOS blocks its first open.
    To open it anyway, try to open it once, then allow it under Open Anyway in
    System Settings > Privacy & Security. Then give it the Accessibility
    permission it asks for.

    Do not run it at the same time as Rectangle: both would move your windows.
    It is tested on macOS 27 only.
  EOS
end
