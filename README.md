# Argless Homebrew tap

Install [Argless](https://github.com/fish0373/argless) on macOS or Linux.

```sh
brew tap fish0373/argless
brew trust --formula fish0373/argless/argless
brew install argless
argless init
```

If your Homebrew version predates the trust command, skip that step.
The formula builds from the verified release source archive with Go.

## Upgrade

```sh
brew update
brew upgrade argless
```

## Maintenance

The Argless release workflow updates the formula URL and SHA-256 after publishing a stable release. The formula uses the dependencies bundled in the source archive.
