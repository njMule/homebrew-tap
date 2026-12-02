# njMule Homebrew tap

[![CI](https://github.com/njMule/homebrew-tap/actions/workflows/ci.yml/badge.svg)](https://github.com/njMule/homebrew-tap/actions/workflows/ci.yml)
[![Update cask](https://github.com/njMule/homebrew-tap/actions/workflows/update-cask.yml/badge.svg)](https://github.com/njMule/homebrew-tap/actions/workflows/update-cask.yml)

Official [Homebrew](https://brew.sh) tap for [njMule](https://njmule.github.io/njMule/) on macOS 13+ (Apple silicon).

## Install

```bash
brew install --cask njmule/tap/njmule
```

This installs `/Applications/njMule.app` and links the `njmule` command-line executable into your `PATH`.

Because njMule is signed ad hoc and not notarized by Apple, macOS Gatekeeper may block its first launch. Open **System Settings -> Privacy & Security** and choose **Open Anyway**, or run:

```bash
xattr -dr com.apple.quarantine /Applications/njMule.app
```

## Upgrade

njMule can update itself from inside the app, or you can upgrade through Homebrew:

```bash
brew upgrade --cask njmule/tap/njmule
```

## Uninstall

```bash
brew uninstall --cask njmule/tap/njmule
```

Your profile (`~/Library/Application Support/njMule`) and completed downloads (`~/Downloads/njMule`) are preserved. Pass `--zap` to also remove njMule's profile, caches and logs (completed downloads still stay).
