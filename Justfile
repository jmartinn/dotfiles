# Day-to-day task runner. `just --list` to see everything.

# Default: show available recipes
default:
    @just --list

# Run full machine setup (idempotent — safe to re-run)
bootstrap:
    ./scripts/run

# Run a specific setup category (e.g. `just bootstrap-only brew`)
bootstrap-only filter:
    ./scripts/run {{filter}}

# Preview what bootstrap would do without running it
bootstrap-dry:
    ./scripts/run --dry

# Install the Android CLI toolchain and SDK (prompts for SDK licenses)
android-setup:
    ./scripts/runs/android

# Deploy symlinks via stow
stow:
    stow .

# Remove symlinks
unstow:
    stow -D .

# Re-deploy (unstow + stow)
restow:
    stow -R .

# Show what stow would link without touching the filesystem
check:
    stow -n -v .

# Update Homebrew packages from the Brewfile
update:
    brew update
    brew upgrade --formula
    brew upgrade --cask $(brew list --cask | grep -vx obs)
    brew bundle --file=brew/Brewfile

# Snapshot current Homebrew state back into the Brewfile
brew-dump:
    brew bundle dump --file=brew/Brewfile --force --no-vscode

# Drop regenerable tool caches (safe — tools repopulate on demand)
clean:
    rm -rf .config/opencode/node_modules
    rm -rf .config/intelephense
    rm -rf .config/mole
    @echo "Cleaned: opencode/node_modules, intelephense, mole"

# Switch Tokyo Night variant across Ghostty, tmux, Nvim, Zed (night|storm|moon|day)
theme variant:
    ./bin/theme-set {{variant}}

# Show repo status
status:
    @git status --short
    @echo ""
    @echo "Branch: $(git branch --show-current)"
    @echo "Ahead/behind: $(git rev-list --left-right --count origin/master...HEAD | awk '{print $2 " ahead, " $1 " behind origin/master"}')"

# Validate Herdr config and installed agent integrations
herdr-check:
    herdr config check
    herdr integration status

# Refresh generated integrations and the user-level skill after `herdr update`
herdr-refresh:
    herdr integration install claude
    herdr integration install codex
    mkdir -p .claude/skills/herdr
    herdr --skill > .claude/skills/herdr/SKILL.md.tmp
    mv .claude/skills/herdr/SKILL.md.tmp .claude/skills/herdr/SKILL.md
    herdr config check

# Opt this Mac into running Herdr from the logged-in GUI domain at login
herdr-host-install:
    ./bin/herdr-host install

herdr-host-start:
    ./bin/herdr-host start

herdr-host-stop:
    ./bin/herdr-host stop

herdr-host-status:
    ./bin/herdr-host status

# Fix OBS virtual camera "code signature invalid" (staples the notarization ticket sysextd needs)
obs-fix:
    xcrun stapler staple /Applications/OBS.app
    codesign --verify --deep --strict /Applications/OBS.app
