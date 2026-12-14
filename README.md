# MacToolbox for Homebrew

Install [MacToolbox](https://github.com/c3-oss/mactoolbox) on macOS 14 or later.

```sh
brew tap c3-oss/mactoolbox
brew trust --cask c3-oss/mactoolbox/mactoolbox
brew install --cask c3-oss/mactoolbox/mactoolbox
```

Gatekeeper may block development prereleases distributed before the first notarized release.

The cask tracks stable releases and verifies the SHA-256 checksum of the universal disk image.
MacToolbox checks for updates automatically. To update using Homebrew instead, run
`brew upgrade --cask --greedy mactoolbox`.

Use `brew uninstall --cask mactoolbox` to remove the app.
