![homebrew-tap — Homebrew formulae for uinaf.](https://uinaf.dev/og/banner/homebrew-tap.png)

# uinaf/homebrew-tap

Install [slopwake](https://github.com/uinaf/slopwake) to keep your Mac awake while coding agents work.

```bash
brew install --cask uinaf/tap/slopwake
```

## Casks

| Cask | Status |
| --- | --- |
| [slopwake](Casks/slopwake.rb) | [Install and use](https://github.com/uinaf/slopwake#readme) |
| [slopguard](Casks/slopguard.rb) | Deprecated. See [slopcouncil](https://github.com/uinaf/ffss/tree/main/skills/slopcouncil) for code review. |
| [slopshipper](Casks/slopshipper.rb) | Retired. See [slopcourier](https://github.com/uinaf/ffss/tree/main/skills/slopcourier) for pull request delivery. |

## Verification

```bash
mise run verify
mise run --force verify
```

The default command reuses cached Homebrew audit and workflow-check results.
Use the forced form after deletions, renames, untracked files, or broad changes.
