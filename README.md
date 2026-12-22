# Homebrew tap

This repository holds Homebrew install recipes for apps from `tomlin256`.

## Brew Manager

Once `Casks/brew-manager.rb` appears here, install the app on an Apple Silicon Mac with:

```sh
brew install --cask tomlin256/tap/brew-manager
```

The recipe downloads [Brew Manager](https://github.com/tomlin256/brew-manager)
from its GitHub release and installs it in `/Applications`. To upgrade, run
`brew upgrade --cask brew-manager`; to remove it, run `brew uninstall --cask brew-manager`.

The app's release workflow publishes the recipe here. Do not edit the version or checksum by hand.

## Zectangle

Install the app on an Apple Silicon Mac with macOS 14 or later:

```sh
brew install --cask tomlin256/tap/zectangle
```

Zectangle is a window manager with snap zones. It is [a fork](https://github.com/tomlin256/zectangle) of
[Rectangle](https://github.com/rxhanson/Rectangle) by Ryan Hanson, which is based on Spectacle, and it is not
affiliated with or supported by either.

It is self-signed, not notarized, so macOS blocks its first open. Try to open it once, then allow it under
Open Anyway in System Settings > Privacy & Security, and give it the Accessibility permission it asks for.
Do not run it at the same time as Rectangle.

To upgrade, run `brew upgrade --cask zectangle`; to remove it, run `brew uninstall --cask zectangle`.
The fork's release command publishes the recipe here. Do not edit the version or checksum by hand.
