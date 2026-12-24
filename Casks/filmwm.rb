cask "filmwm" do
  version "1.0.6"
  sha256 "564a9e43c4590897896c2e17ccde4f85ebf3c217d35f7a407b4fb78037996725"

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
