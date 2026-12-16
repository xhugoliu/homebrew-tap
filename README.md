# xhugoliu Homebrew Tap

Personal [Homebrew](https://brew.sh) Cask tap for macOS (Apple Silicon) apps.

## Available Casks

| Cask | Description | Repository |
| --- | --- | --- |
| `filmwm` | Keyboard-first horizontal filmstrip scrolling window manager for macOS | [xhugoliu/filmwm](https://github.com/xhugoliu/filmwm) |
| `clickey` | Keyboard-driven cursor control | [xhugoliu/clickey](https://github.com/xhugoliu/clickey) |

## Installation

```bash
# Add and trust this tap (Homebrew 7+ requires trusting third-party taps once)
brew tap xhugoliu/tap
brew trust xhugoliu/tap

# Install FilmWM (includes `filmwmctl` CLI symlink)
brew install --cask --no-quarantine xhugoliu/tap/filmwm

# Install Clickey
brew install --cask --no-quarantine xhugoliu/tap/clickey
```

> Both apps are currently ad-hoc signed (not Apple-notarized), so `--no-quarantine` skips the Gatekeeper quarantine prompt. If installed without `--no-quarantine`, clear quarantine once via:
> ```bash
> xattr -dr com.apple.quarantine /Applications/FilmWM.app
> xattr -dr com.apple.quarantine /Applications/Clickey.app
> ```

## Upgrade & Uninstall

```bash
brew upgrade --cask filmwm clickey
brew uninstall --cask --zap filmwm
```
