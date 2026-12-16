cask "not100" do
  version "1.2.2"
  sha256 "64b333757076a68f4e1ab39ec2aa4d19f8210c4c22a99772e525c2e19a561004"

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
    "~/Library/LaunchAgents/battery.plist",
    "~/Library/LaunchAgents/com.battery.dischargetracker.plist",
    "~/Library/LaunchAgents/com.battery.health.plist",
    "~/Library/LaunchAgents/com.battery.logger.plist",
    "~/Library/LaunchAgents/com.battery.monthlyreport.plist",
    "~/Library/LaunchAgents/com.battery.tempguard.plist",
    "~/Library/LaunchAgents/com.battery.watchdog.plist",
    "~/Library/Preferences/app.not100.mac.plist",
  ]

  caveats <<~EOS
    Not100 v#{version} is currently ad-hoc signed. If macOS shows an unidentified
    developer prompt on first open, clear quarantine once:
      xattr -r -d com.apple.quarantine /Applications/Not100.app

    To enable AppleSMC charge control, run the one-time helper setup inside
    Not100 → Settings → Run Setup in Terminal (or run install.sh from the repo).
    To completely remove Not100 and re-enable normal charging:
      curl -fsSL https://raw.githubusercontent.com/not100mac/Not100/main/uninstall.sh | bash
  EOS
end
