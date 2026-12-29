# homebrew-tap

[Homebrew](https://brew.sh) formulae by [kryptamine](https://github.com/kryptamine), for macOS and Linux.

| Formula | What it is | Install |
| --- | --- | --- |
| [postal](https://github.com/kryptamine/postal) | A keyboard-driven mail client for the terminal | `brew install kryptamine/tap/postal` |

## Upgrade and uninstall

```sh
brew update && brew upgrade <formula>
brew uninstall <formula>
```

Or, in a `Brewfile`:

```ruby
brew "kryptamine/tap/<formula>", trusted: true
```

## Issues

Report a problem in the repository of the formula's project, linked above.

The release workflow of each project writes its formula, so an edit made here is overwritten by the next release.
