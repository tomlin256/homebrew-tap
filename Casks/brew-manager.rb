cask "brew-manager" do
  version "0.5.0"
  sha256 "4627b395316fc37c0b4323e60adf47318f263d11b551a2568877c10b47a1d4ba"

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
