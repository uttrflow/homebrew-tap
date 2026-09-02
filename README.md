# Uttrflow Homebrew tap

```sh
brew install --cask uttrflow/tap/uttrflow
```

Uttrflow is a voice dictation app and clipboard manager for macOS. Speech to text runs
on your own machine; transcripts never leave it.

Source: [uttrflow/uttrflow-swift](https://github.com/uttrflow/uttrflow-swift) ·
Downloads: [uttrflow/releases](https://github.com/uttrflow/releases)

## After installing

This build is **not notarised by Apple**, so macOS quarantines it and reports that the
app is damaged. It is not. Clear the flag once:

```sh
xattr -dr com.apple.quarantine "/Applications/Uttrflow.app"
```

Homebrew always applies quarantine and no longer has a flag to skip it, so this is
needed however you install. It stops being necessary once the app ships signed with a
Developer ID and notarised.

## Updating

The app updates itself through Sparkle, so the cask is marked `auto_updates true` and
`brew upgrade` leaves the installed copy alone.
