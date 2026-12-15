# Homebrew Tap for Devsport

Official Homebrew Cask tap for [Devsport](https://devsport.app) — a native Swift 6 macOS menu bar utility and live log console for localhost ports, Git worktrees, and Docker databases.

## Install

```bash
brew install --cask thekeldeo/tap/devsport
```

> **Pre-notarization note:** Current staged releases are ad-hoc signed while Apple Developer ID notarization is being finalized. If macOS Gatekeeper warns on first launch, run:
>
> ```bash
> xattr -dr com.apple.quarantine /Applications/Devsport.app
> ```

## Links

- Website: https://devsport.app
- Source & Releases: https://github.com/thekeldeo/devsport
