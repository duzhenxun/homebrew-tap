# Homebrew Tap for PopMac

Official Homebrew Tap for [PopMac](https://popmac.app) — AI-powered native Mac cleaner, cache, port & startup manager.

## Install

```bash
brew tap duzhenxun/tap
brew trust duzhenxun/tap   # required on Homebrew 5+ for third-party taps
brew install --cask popmac
```

Or install directly:

```bash
brew install --cask duzhenxun/tap/popmac
```

## Upgrade

```bash
brew upgrade --cask popmac
```

## Uninstall

```bash
brew uninstall --cask popmac
```

To also remove preferences and local caches:

```bash
brew uninstall --cask --zap popmac
```
