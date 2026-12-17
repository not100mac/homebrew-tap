cask "not100" do
  version "1.2.7"
  sha256 "67c2e50d45e51bc6740325045b26e4285a8da3f1d7fc6977bed4588071f63208"

  url "https://github.com/not100mac/Not100/releases/download/v#{version}/Not100-#{version}.dmg",
      verified: "github.com/not100mac/Not100/"
  name "Not100"
  desc "Native AppleSMC battery charge limiter and power monitor for Apple Silicon"
  homepage "https://not100.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Not100.app"

  zap trash: [
    "~/.battery",
    "~/Library/Application Support/app.not100.mac",
    "~/Library/LaunchAgents/battery.plist",
    "~/Library/LaunchAgents/com.battery.dischargetracker.plist",
    "~/Library/LaunchAgents/com.battery.health.plist",
    "~/Library/LaunchAgents/com.battery.logger.plist",
    "~/Library/LaunchAgents/com.battery.lowsleep.plist",
    "~/Library/LaunchAgents/com.battery.monthlyreport.plist",
    "~/Library/LaunchAgents/com.battery.tempguard.plist",
    "~/Library/LaunchAgents/com.battery.watchdog.plist",
    "~/Library/Preferences/app.not100.mac.plist",
  ]

  caveats <<~EOS
    Not100 v#{version} is currently ad-hoc signed. To skip the macOS Gatekeeper prompt,
    install with:
      brew install --cask --no-quarantine not100mac/tap/not100
    Or clear quarantine manually after install:
      xattr -r -d com.apple.quarantine /Applications/Not100.app

    To enable AppleSMC charge control, open Not100 → Settings → Install Helper
    (or run install.sh from https://github.com/not100mac/Not100).
    To completely remove Not100, its helper binaries, sudoers rules, and re-enable normal charging:
      curl -fsSL https://raw.githubusercontent.com/not100mac/Not100/main/uninstall.sh | bash
  EOS
end
