cask "brew-manager" do
  version "0.4.0"
  sha256 "f2fb29a37f6f692268e57cad0780d33b5ec6c32f617405cb3c4d8068cd811212"

  url "https://github.com/tomlin256/brew-manager/releases/download/v#{version}/Brew-Manager-#{version}-arm64.dmg"
  name "Brew Manager"
  desc "Menu bar status of outdated Homebrew packages"
  homepage "https://github.com/tomlin256/brew-manager"

  depends_on arch: :arm64
  depends_on :macos

  app "Brew Manager.app"

  uninstall quit: "io.github.tomlin256.brew-manager"

  zap trash: [
    "~/Library/Application Support/brew-manager",
    "~/Library/Logs/brew-manager.log*",
  ]

  caveats <<~EOS
    Brew Manager is signed ad hoc, not notarized, so macOS blocks its first open.
    To open it anyway, try to open it once, then allow it under Open Anyway in
    System Settings > Privacy & Security.
    To start it at each login, add it under Open at Login in
    System Settings > General > Login Items & Extensions.
  EOS
end
