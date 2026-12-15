# Homebrew Tap for Porthole

Official Homebrew Cask tap for [Porthole](https://porthole.app) — a native Swift 6 macOS menu bar utility and live log console for localhost ports, Git worktrees, and Docker databases.

## Install

```bash
brew install --cask thekeldeo/tap/porthole
```

> **Pre-notarization note:** Current staged releases are ad-hoc signed while Apple Developer ID notarization is being finalized. If macOS Gatekeeper warns on first launch, run:
>
> ```bash
> xattr -dr com.apple.quarantine /Applications/Porthole.app
> ```

## Links

- Website: https://porthole.app
- Source & Releases: https://github.com/thekeldeo/porthole
