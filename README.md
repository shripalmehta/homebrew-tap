# shripalmehta/tap

Homebrew tap for [VectorLook](https://github.com/shripalmehta/vectorlook), which adds
Quick Look previews and Finder thumbnails for DXF and CorelDRAW (.cdr) files on macOS.

```bash
brew install --cask shripalmehta/tap/vectorlook
```

VectorLook isn't notarized, so macOS needs a one-time OK after installing. See the
[VectorLook README](https://github.com/shripalmehta/vectorlook#one-time-gatekeeper-step).

## Updating the cask

After a new VectorLook release, set `version` and `sha256` in `Casks/vectorlook.rb`. The
checksum is in the `.sha256` file attached to the release.
