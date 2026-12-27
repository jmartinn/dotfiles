# dotfiles

Personal macOS development environment, managed with [GNU Stow](https://www.gnu.org/software/stow/) for symlink deployment.

## What's in here

- **Shell** — zsh + [Starship](https://starship.rs/) prompt
- **Terminal** — [Ghostty](https://ghostty.org/) (primary) + [tmux](https://github.com/tmux/tmux)
- **Editor** — [Neovim](https://neovim.io/) with a Lua-based config
- **WM** — [AeroSpace](https://github.com/nikitabobko/AeroSpace) tiling window manager
- **Tooling** — Homebrew for packages, [fnm](https://github.com/Schniz/fnm) for Node, [Bun](https://bun.sh/) for JS runtime, [Just](https://github.com/casey/just) for task running

## Fresh-machine setup

```sh
# 1. Clone into ~/dotfiles
git clone git@github.com:jmartinn/dotfiles.git ~/dotfiles && cd ~/dotfiles

# 2. Bootstrap (installs Homebrew, runs all setup scripts)
./scripts/run

# 3. Deploy symlinks
stow .
```

Once `just` is installed (from step 2), prefer `just <verb>` for everyday tasks — see `just --list`.

## Layout

```
.config/         Application configs (nvim, ghostty, tmux, aerospace, …)
.zshrc           Shell config
brew/Brewfile    Homebrew package definitions
scripts/         Setup orchestration
  run            Entrypoint, supports filter + --dry
  runs/          Modular setup scripts (homebrew, fonts, ssh-gpg, …)
Justfile         Day-to-day task runner
CLAUDE.md        Guidance for Claude Code sessions
```

## Common tasks

| Command | What it does |
|---|---|
| `just bootstrap` | Run full machine setup |
| `just stow` | Deploy symlinks |
| `just check` | Dry-run stow (see what would change) |
| `just update` | brew update + upgrade + bundle install |
| `just brew-dump` | Refresh `brew/Brewfile` from current state |
| `just clean` | Clear caches / regenerable tool dirs |

## GitHub pull requests in LazyGit

The config lives in `.config/lazygit/config.yml`. On macOS, `scripts/runs/links`
symlinks that file to `~/Library/Application Support/lazygit/config.yml`, which
is LazyGit's standard config location. No shell environment setting is required;
restart LazyGit after bootstrap. If a real config already exists at that path,
preserve any settings from it and move it aside before running the links script.

In the **Branches → Local branches** panel:

| Key | Action |
|---|---|
| `v` | Pick from up to 100 open PRs and check out the selected branch |
| `V` | Pick from up to 100 of your PRs (open, closed or merged) and read the details and discussion in a popup |

Use arrow keys and Enter to choose a PR; Escape closes the picker or popup.
`V` does not switch branches. `v` runs `gh pr checkout`, so commit or stash
conflicting local changes before switching branches.

Both commands require `gh auth login` and use GitHub CLI's default repository.
For a fork, the PR belongs to the original repository where it was opened.
Check the resolved repository with `gh repo view --json nameWithOwner`.
If needed, run `gh repo set-default upstream` (or `gh repo set-default owner/repo`)
once inside that checkout. This changes GitHub CLI's default for PRs, issues and
other API commands; it does not change Git's push remote.

For example, inside the `bitchat-android` fork, these commands read PR #985
directly in the terminal without checking out its branch:

```sh
gh pr view 985 --repo permissionlesstech/bitchat-android
gh pr view 985 --repo permissionlesstech/bitchat-android --comments
gh pr diff 985 --repo permissionlesstech/bitchat-android
```

The checkout picker follows the [LazyGit custom commands collection](https://github.com/jesseduffield/lazygit/wiki/Custom-Commands-Compendium#list-and-select-github-pr-for-checkout).

## License

See `.config/nvim/LICENSE` for the Neovim config; the rest is MIT-style "do what you want."
