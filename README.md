# Luminoid/homebrew-tap

Homebrew formulae and casks for [Luminoid](https://luminoid.dev)'s Mac tools. Install by fully qualified name; Homebrew 6 trusts that one formula or cask on first install, no separate `brew tap` step needed.

| Package | Kind | Install | What it is |
|---------|------|---------|------------|
| [File Studio](https://github.com/Luminoid/FileStudio) | Cask | `brew install --cask luminoid/tap/file-studio` | File browser with media playback, conversion, and PDF editing (Apple silicon, macOS 15+, notarized DMG) |
| [Tethersnap](https://github.com/Luminoid/Tethersnap) | Cask | `brew install --cask luminoid/tap/tethersnap` | Mac app + CLI that export photos and videos from game consoles, cameras, and drives (macOS 15+, notarized DMG) |
| [Monolith](https://github.com/Luminoid/Monolith) | Formula | `brew install luminoid/tap/monolith` | Swift CLI that scaffolds iOS apps, Swift Packages, and Swift CLIs (builds from source; needs Xcode 26) |

To use short names (`brew install monolith`, `brew upgrade tethersnap`), trust the tap once:

```bash
brew trust luminoid/tap && brew tap luminoid/tap
```

A bare `brew tap luminoid/tap` without the trust step fails on Homebrew 6 with "invalid syntax in tap"; that is the [tap-trust gate](https://docs.brew.sh/Tap-Trust), not a broken tap.

## Updating

- For **File Studio** and **Tethersnap**, update `version` and `sha256` in [`Casks/file-studio.rb`](Casks/file-studio.rb) or [`Casks/tethersnap.rb`](Casks/tethersnap.rb) after each release. Run `shasum -a 256` on the published DMG (`FileStudio-<version>.dmg` or `Tethersnap-<version>.dmg`).
- For **Monolith**, update `url` and `sha256` in [`Formula/monolith.rb`](Formula/monolith.rb) using the tag tarball (`curl -fsSL <tarball> | shasum -a 256`).

Before pushing, run `brew style .` from the checkout. Make sure `brew --repository luminoid/tap` contains your edits before checking the installed tap.

```bash
brew livecheck --cask file-studio tethersnap
brew audit --cask file-studio tethersnap
brew audit --strict monolith
```

## License

The tap, File Studio, and Tethersnap use the MIT license. Monolith uses Apache-2.0. Bundled third-party tools and libraries retain their own licenses.
