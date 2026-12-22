<a id="zh"></a>

# xhugoliu Homebrew Tap

<p align="center"><a href="#en">English</a></p>

面向 macOS（Apple Silicon）应用的个人 [Homebrew](https://brew.sh) Cask 软件源。

## 可用 Cask

| Cask | 说明 | 仓库 |
| --- | --- | --- |
| `filmwm` | 极简、键盘优先的 macOS 水平胶片滚动窗口管理器 | [xhugoliu/filmwm](https://github.com/xhugoliu/filmwm) |
| `clickey` | 键盘接管光标 | [xhugoliu/clickey](https://github.com/xhugoliu/clickey) |

## 安装

```bash
# 添加并信任此 tap（Homebrew 7+ 首次使用第三方 tap 时需要信任一次）
brew tap xhugoliu/tap
brew trust xhugoliu/tap

# 安装 FilmWM（包含 `filmwmctl` CLI 软链接）
brew install --cask --no-quarantine xhugoliu/tap/filmwm

# 安装 Clickey
brew install --cask --no-quarantine xhugoliu/tap/clickey
```

> 两款应用目前均采用 ad-hoc 签名（未经 Apple 公证），因此使用 `--no-quarantine` 可跳过 Gatekeeper 隔离提示。若安装时未加 `--no-quarantine`，可执行以下命令手动清除一次隔离属性：
> ```bash
> xattr -dr com.apple.quarantine /Applications/FilmWM.app
> xattr -dr com.apple.quarantine /Applications/Clickey.app
> ```

## 升级与卸载

```bash
brew upgrade --cask filmwm clickey
brew uninstall --cask --zap filmwm
```

## 许可证

[MIT](./LICENSE)

---

<a id="en"></a>

# xhugoliu Homebrew Tap

<p align="center"><a href="#zh">简体中文</a></p>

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

## License

[MIT](./LICENSE)
