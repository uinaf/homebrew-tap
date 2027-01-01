![homebrew-tap — Homebrew formulae for uinaf.](https://uinaf.dev/og/banner/homebrew-tap.png)

# uinaf/homebrew-tap

Choose a tool for your platform and run only its two commands.

## macOS 26 or later

[slopwake](https://github.com/uinaf/slopwake#readme) keeps your Mac awake while coding agents work.

```bash
brew trust --cask uinaf/tap/slopwake
brew install --cask uinaf/tap/slopwake
```

## Linux or macOS 15 or later on Apple silicon

[recall](https://github.com/uinaf/recall#readme) finds what you told your coding agent and what it answered.

```bash
brew trust --formula uinaf/tap/recall
brew install uinaf/tap/recall
```

[git-ship](https://github.com/uinaf/git-ship#readme) watches your pull request and tells you when it needs you.

```bash
brew trust --formula uinaf/tap/git-ship
brew install uinaf/tap/git-ship
```

## Verification

```bash
mise run verify
mise run --force verify
```

The default command reuses cached Homebrew audit results. Pull requests also
check the workflows.
Use the forced form after deletions, renames, untracked files, or broad changes.
