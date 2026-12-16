# Nearfield Homebrew tap

```sh
brew trust billboard94/tap      # Homebrew loads a third-party tap only once you trust it
brew install billboard94/tap/farfield
brew install --cask billboard94/tap/farfield-shield   # optional: silencing on macOS
```

| Formula | What it is |
|---|---|
| [`farfield`](Formula/farfield.rb) | Shows which services on your computer talk to the internet, how much, and where. [Source and releases](https://github.com/Billboard94/farfield). |

| Cask | What it is |
|---|---|
| [`farfield-shield`](Casks/farfield-shield.rb) | Farfield Shield, the Network Extension that lets farfield silence services and block destinations on macOS. Open it once after installing or upgrading, and approve the extension. |

Each formula and cask points at a release download and pins its SHA-256. The
release's `SHA256SUMS` is signed through Sigstore; the release notes give
the `cosign verify-blob` command.
