# DouweBos Homebrew tap

```sh
brew install --cask douwebos/tap/argus
```

| Cask | App |
| --- | --- |
| `argus` | [Argus for Mac](https://argus.houwert.dev/), Apple silicon, macOS 15 or later |

Argus updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`. The cask is bumped automatically by Argus's release workflow.

`brew uninstall --zap --cask argus` removes the app's caches and preferences but keeps your Argus data in `~/.argus`.
