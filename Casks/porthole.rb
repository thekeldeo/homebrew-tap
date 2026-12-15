cask "porthole" do
  version "0.1.2"
  sha256 "c284e9bcb41a6dc9de59b010b6d471f9533eddac85caa4fe4e25ad50fbe67ed4" # Updated by .github/workflows/release.yml with SHA-256 from build/SHA256SUMS.txt

  url "https://github.com/thekeldeo/porthole/releases/download/v#{version}/Porthole-v#{version}.dmg"
  name "Porthole"
  desc "Native macOS menu bar utility and live log console for localhost"
  homepage "https://porthole.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Porthole.app"

  zap trash: [
    "~/Library/Application Support/DevBar",
    "~/Library/Application Support/Porthole",
    "~/Library/Preferences/com.thekeldeo.devbar.plist",
  ]

  # Remove caveats once Developer ID notarization is active and submitting to homebrew/homebrew-cask.
  caveats <<~EOS
    Interim custom tap builds (thekeldeo/tap/porthole) may be ad-hoc signed before Apple notarization is enabled.
    If macOS Gatekeeper blocks first launch, clear the quarantine attribute or open via System Settings → Privacy & Security:
      xattr -dr com.apple.quarantine /Applications/Porthole.app
  EOS
end
