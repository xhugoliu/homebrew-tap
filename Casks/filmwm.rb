cask "filmwm" do
  version "1.0.5"
  sha256 "c46273d2c6b7d7cc3e46a4bb9e64a211dcc6837612b5b3b41133fe38649ee6b7"

  url "https://github.com/xhugoliu/filmwm/releases/download/v#{version}/FilmWM-v#{version}-arm64.dmg"
  name "FilmWM"
  desc "Keyboard-first horizontal filmstrip scrolling window manager"
  homepage "https://github.com/xhugoliu/filmwm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "FilmWM.app"
  binary "#{appdir}/FilmWM.app/Contents/MacOS/filmwmctl"

  zap trash: [
    "~/.config/filmwm",
    "~/Library/Application Support/filmwm",
    "~/Library/Caches/filmwm",
  ]

  caveats <<~EOS
    Grant Accessibility permission in:
      System Settings -> Privacy & Security -> Accessibility -> FilmWM

    This release is ad-hoc signed (not Apple-notarized). If macOS Gatekeeper blocks launch:
      xattr -dr com.apple.quarantine /Applications/FilmWM.app
    Or install with:
      brew install --cask --no-quarantine xhugoliu/tap/filmwm
  EOS
end
