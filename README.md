# dotfiles

macOS setup: Homebrew installs software, [mise](https://mise.jdx.dev) manages
runtimes, dotfile symlinks and macOS settings.

- `Brewfile`: formulae, casks, App Store apps
- nvim: stock [LazyVim starter](https://www.lazyvim.org/installation), cloned by bootstrap
- `home/`: config files, symlinked into `~`
- `home/.config/mise/config.toml`: runtimes, symlink list, macOS settings

## New Mac

Sign in to the App Store first, then:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"
brew install mise
git clone https://github.com/pnodet/dotfiles.git ~/.dotfiles
mkdir -p ~/.config/mise
ln -s ~/.dotfiles/home/.config/mise/config.toml ~/.config/mise/config.toml
mise bootstrap --dry-run
mise bootstrap
```

By hand: `rustup default stable`, SSH keys, `~/.npmrc`, `.env` files, app sign-ins.

Claude Code hooks: `~/.claude/settings.json` is not in this repo, so merge these
into its `hooks`:

```json
{
  "PreToolUse": [
    { "matcher": "Bash|Monitor", "hooks": [{ "type": "command", "command": "~/.claude/hooks/block-kill-by-name", "timeout": 5 }] }
  ],
  "SessionStart": [
    { "hooks": [{ "type": "command", "command": "~/.claude/hooks/zsh-literal-globs", "timeout": 5 }] }
  ]
}
```

Also set this at its top level, which keeps Claude's attribution lines out of
commits and PRs:

```json
"attribution": { "commit": "", "pr": "" }
```

## Day to day

```sh
mise dot add ~/.some-config   # manage a new file
mise dot status               # check the symlinks
mise upgrade                  # update bun and pnpm
mise use -g --pin node@latest # update node, which is pinned
```

Never commit secrets: this repo is public.
