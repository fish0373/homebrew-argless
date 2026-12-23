# Argless Homebrew tap

Install [Argless](https://github.com/fish0373/argless) on macOS or Linux.

```sh
brew tap fish0373/argless
brew trust --formula fish0373/argless/argless
brew install argless
argless init
```

If your Homebrew version predates the trust command, skip that step.
Homebrew verifies and installs the prebuilt release binary for macOS or Linux on ARM64 or x86-64. Go is not required.

## Upgrade

```sh
brew update
brew upgrade argless
```

## Maintenance

The Argless release workflow updates the version and SHA-256 checksums for all four platforms after publishing a stable release.
