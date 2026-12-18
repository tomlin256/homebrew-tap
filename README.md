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
