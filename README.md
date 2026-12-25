# Xtrim on macOS

Install the Xtrim terminal client and Mesh on Apple Silicon or Intel.

```sh
brew install zichao-xu/tap/xtrim
xtrim version
xtrim mesh
```

This tap follows stable [Xtrim releases](https://github.com/Zichao-xu/Xtrim/releases)
that include both Mac archives. The formula installs no kernel extension or background service.
Use `brew update && brew upgrade xtrim` to upgrade or `brew uninstall xtrim` to remove
the client. Network identities remain on disk.

An hourly GitHub Actions check verifies both Mac archives against the release checksums before updating the formula. Run **Update Xtrim** manually to recheck the current version.

## From the axis formula

The client moved from AXIS to Xtrim. The `axis` formula stays at v29 and no longer updates.
Xtrim uses its own command, service and data directory, and does not import an existing AXIS network.
Keep `axis` until you have set the network up again in Xtrim. Both can be installed together.
