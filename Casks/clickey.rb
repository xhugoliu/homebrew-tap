cask "clickey" do
  version "1.1.0"
  sha256 "7d8c22a20aaf4c351859f01eef92757b5ab6dfa8ddcc0b8ef4a8ddb6cf283b47"

  url "https://github.com/xhugoliu/clickey/releases/download/v#{version}/Clickey_#{version}_aarch64.dmg"
  name "Clickey"
  desc "Keyboard-driven cursor control"
  homepage "https://github.com/xhugoliu/clickey"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Clickey.app"

  zap trash: [
    "~/Library/Application Support/com.xhugoliu.clickey",
    "~/Library/Caches/com.xhugoliu.clickey",
    "~/Library/Logs/com.xhugoliu.clickey",
    "~/Library/Preferences/com.xhugoliu.clickey.plist",
    "~/Library/WebKit/com.xhugoliu.clickey",
  ]

  caveats <<~EOS
    Grant Accessibility permission in:
      System Settings -> Privacy & Security -> Accessibility -> Clickey

    This release is ad-hoc signed (not Apple-notarized). If macOS Gatekeeper blocks launch:
      xattr -dr com.apple.quarantine /Applications/Clickey.app
    Or install with:
      brew install --cask --no-quarantine xhugoliu/tap/clickey
  EOS
end
