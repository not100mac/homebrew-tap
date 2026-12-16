# Homebrew Tap for Not100

Official Homebrew tap for [Not100](https://not100.pages.dev/) — native AppleSMC battery charge limiter for Apple Silicon Macs (`macOS 14+`).

## Install

```bash
brew install --cask not100mac/tap/not100
```

If macOS shows an unidentified developer prompt on first launch:
```bash
xattr -r -d com.apple.quarantine /Applications/Not100.app
```

Then install the AppleSMC helper (one-time) via **Not100 → Settings → Run Setup in Terminal**, or:
```bash
curl -fsSL https://raw.githubusercontent.com/not100mac/Not100/main/install.sh | bash
```
