![homebrew-tap — Homebrew formulae for uinaf.](https://uinaf.dev/og/banner/homebrew-tap.png)

# uinaf/homebrew-tap

```bash
brew install --cask uinaf/tap/slopwake
brew install uinaf/tap/recall
```

| Tool | What it does | Runs on |
| --- | --- | --- |
| [slopwake](https://github.com/uinaf/slopwake#readme) | Keeps your Mac awake while coding agents work. | macOS 26 |
| [recall](https://github.com/uinaf/recall#readme) | Finds what you told your coding agent, and what it answered. | macOS 15 on Apple silicon, Linux |

## Verification

```bash
mise run verify
mise run --force verify
```

The default command reuses cached Homebrew audit and workflow-check results.
Use the forced form after deletions, renames, untracked files, or broad changes.
