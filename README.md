# vahe-evoyan/tap

Homebrew tap for my projects.

```sh
brew install --cask vahe-evoyan/tap/<cask>   # apps
brew install vahe-evoyan/tap/<formula>       # command-line tools
```

The first install taps the repo automatically. After that, `brew upgrade` keeps
everything current. In a `Brewfile`:

```ruby
tap "vahe-evoyan/tap"
cask "<cask>"
```

## Packages

| Name | Kind | What it is |
|---|---|---|
| [MLXpress](https://github.com/vahe-evoyan/mlxpress) | Cask | Download, serve and test local MLX models on Apple silicon. |

## Layout

- `Casks/`: macOS apps. Every cask must be Developer ID signed and notarized,
  because Homebrew quarantines cask downloads and Gatekeeper blocks anything else.
- `Formula/`: command-line tools.

## Maintenance

- `tests.yml` runs `brew test-bot` (style, audit, install) on every PR.
- `autobump.yml` runs daily and opens a PR when a package has a new release
  (via each package's `livecheck`).
- `publish.yml` pulls bottles for a formula PR (`brew pr-pull`).
