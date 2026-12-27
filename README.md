![homebrew-tap — Homebrew formulae for uinaf.](https://uinaf.dev/og/banner/homebrew-tap.png)

# uinaf/homebrew-tap

```bash
brew trust uinaf/tap
brew install --cask uinaf/tap/slopwake
brew install --cask uinaf/tap/hex@beta
brew install uinaf/tap/recall
brew install uinaf/tap/git-ship
```

| Tool | What it does | Runs on |
| --- | --- | --- |
| [slopwake](https://github.com/uinaf/slopwake#readme) | Keeps your Mac awake while coding agents work. | macOS 26 |
| [Blood Hex](https://anoma.ly/hex/blood/) | Anomaly's local voice dictation beta. Replaces stable Hex and updates itself. | macOS 15 on Apple silicon |
| [recall](https://github.com/uinaf/recall#readme) | Finds what you told your coding agent, and what it answered. | macOS 15 on Apple silicon, Linux |
| [git-ship](https://github.com/uinaf/git-ship#readme) | Watches your pull request and tells you when it needs you. | macOS 15 on Apple silicon, Linux |

Stable Hex conflicts with `hex@beta`. Remove it first with
`brew uninstall --cask anomalyco/tap/hex` (or `anomaly-hex`).

## Verification

```bash
mise run verify
mise run --force verify
```

The default command reuses cached Homebrew audit and workflow-check results.
Use the forced form after deletions, renames, untracked files, or broad changes.
