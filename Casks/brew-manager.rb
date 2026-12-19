cask "brew-manager" do
  version "0.3.1"
  sha256 "2e898397ef158747a00e950b23b883cd92e31ab7a8b95e9817f8e1726623ed6a"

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
    "~/Library/Logs/brew-manager.log",
  ]

  caveats <<~EOS
    Brew Manager is signed ad hoc, not notarized, so macOS blocks its first open.
    To open it anyway, try to open it once, then allow it under Open Anyway in
    System Settings > Privacy & Security.
    To start it at each login, add it under Open at Login in
    System Settings > General > Login Items & Extensions.
  EOS
end
