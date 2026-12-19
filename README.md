# AXIS on macOS

Install the AXIS terminal client and Mesh on Apple Silicon or Intel.

```sh
brew install zichao-xu/tap/axis
axis version
axis mesh
```

This tap follows numbered [AXIS releases](https://github.com/Zichao-xu/AXIS/releases),
including previews. The formula installs no kernel extension or background service.
Use `brew update && brew upgrade axis` to upgrade or `brew uninstall axis` to remove
the client. Network identities remain on disk.

An hourly GitHub Actions check verifies both Mac ZIPs against the release checksums before updating the formula. Run **Update AXIS** manually to recheck the current version.
