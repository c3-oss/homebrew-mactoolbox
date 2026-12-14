# MacToolbox for Homebrew

Install [MacToolbox](https://github.com/c3-oss/mactoolbox) on macOS 14 or later.

```sh
brew install --cask c3-oss/mactoolbox/mactoolbox
```

The initial 0.2.2 development build is ad hoc signed. Gatekeeper may block it until the first notarized release is available.

The cask tracks stable releases and verifies the SHA-256 checksum of the universal disk image.
MacToolbox checks for updates automatically. To update using Homebrew instead, run
`brew upgrade --cask --greedy mactoolbox`.

Use `brew uninstall --cask mactoolbox` to remove the app.
