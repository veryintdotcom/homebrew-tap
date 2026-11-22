# Focus for Homebrew

Focus Free plays local videos, browses folders and SD cards, and saves trimmed copies. It works offline on macOS 14 Sonoma or later, on Apple Silicon and Intel Macs.

## Install

```sh
brew install veryintdotcom/tap/focus-video
```

Both Focus and [HeyFocus](https://formulae.brew.sh/cask/focus) use the app filename `Focus.app`. Homebrew blocks this install while the HeyFocus cask is installed.

## Moving from the old Focus cask

If you installed Focus from this tap as `veryintdotcom/tap/focus`, quit Focus and run:

```sh
brew uninstall --cask veryintdotcom/tap/focus
brew install veryintdotcom/tap/focus-video
```

This replaces the app and keeps your Focus settings and library. Use the full tap name shown above. The short token `focus` belongs to HeyFocus.

[Focus website](https://use-focus.com/)
