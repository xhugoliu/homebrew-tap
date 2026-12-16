cask "filmwm" do
  version "1.0.0"
  sha256 "69475dbbde2c4fcc102b170c12d0cc177137c01b1266d0130dbdaf7a30863b43"

  url "https://github.com/xhugoliu/filmwm/releases/download/v#{version}/FilmWM-v#{version}-arm64.dmg"
  name "FilmWM"
  desc "Keyboard-first horizontal filmstrip scrolling window manager"
  homepage "https://github.com/xhugoliu/filmwm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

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
