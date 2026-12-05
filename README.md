# Rivergate Homebrew Tap

Homebrew formulae for [Rivergate](https://rivergate.dev).

## Install the CLI

```sh
brew tap rivergate-dev/tap
brew install rivergate-dev/tap/rivergate
rivergate version
```

Upgrade with `brew upgrade rivergate`. Linux (Homebrew on Linux) and macOS, arm64 and amd64, are supported.

## How releases work

`Formula/rivergate.rb` is generated, not hand-edited. Pushing a `vX.Y.Z` tag to [rivergate-cli](https://github.com/rivergate-dev/rivergate-cli) builds the binaries, publishes a GitHub release with checksums, and commits the updated formula here. The template lives in `rivergate-cli/packaging/homebrew/`.

Maintainers: the CLI repo needs an Actions secret `HOMEBREW_TAP_TOKEN`, a fine-grained token with Contents read/write on this repository.
