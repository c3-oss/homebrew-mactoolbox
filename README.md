# MacToolbox for Homebrew

Install [MacToolbox](https://github.com/c3-oss/mactoolbox) on macOS 14 or later.

```sh
brew tap c3-oss/mactoolbox
brew trust --cask c3-oss/mactoolbox/mactoolbox
brew install --cask c3-oss/mactoolbox/mactoolbox
```

MacToolbox checks for updates automatically. To update using Homebrew instead, run
`brew upgrade --cask --greedy mactoolbox`.

Use `brew uninstall --cask mactoolbox` to remove the app.
