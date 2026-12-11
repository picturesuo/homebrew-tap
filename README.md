# picturesuo/tap

Homebrew casks for apps by picturesuo.

```sh
brew install --cask picturesuo/tap/loon
```

The full name also tells Homebrew to trust that one cask from this tap, which Homebrew 6 and later
require for casks outside its official catalog.

| Cask | App |
|---|---|
| `loon` | [Loon](https://github.com/picturesuo/loon), a browser for the Mac with spaces, a sidebar and Arc import. Its cask is added with Loon's first release. |

## Why these apps open without a warning

These apps are signed with their own certificates, not an Apple Developer ID, and are not notarized by
Apple. macOS blocks such an app when it is downloaded, and the official Homebrew catalog no longer accepts
them. Each cask here downloads the app from its GitHub release, checks it against the SHA-256 in the cask,
and then removes the quarantine mark macOS puts on downloads, so the app opens straight away. Install only if
you trust the app's source, which is public in its repository.

Without Homebrew, download the app from its Releases page and allow it once in System Settings > Privacy &
Security > Open Anyway; each app's install guide has the steps.

## Updating and removing

```sh
brew upgrade --cask loon
brew uninstall --cask loon          # removes the app
brew uninstall --zap --cask loon    # also removes the app's data
```
