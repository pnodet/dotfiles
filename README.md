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
mise bootstrap --from https://github.com/pnodet/dotfiles.git --from-dir ~/.dotfiles --config-dir home/.config/mise
```

The last command clones this repo, links `~/.config/mise` to it, then applies everything.
If it stops partway, fix the cause and run `mise bootstrap`.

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

Also set these at its top level. They keep Claude's attribution lines and session
links out of commits and PRs, and start Claude's worktrees from the local commit:

```json
"attribution": { "commit": "", "pr": "", "sessionUrl": false },
"worktree": { "baseRef": "head" }
```

## Before erasing a Mac

1. `repo-audit`: lists what each repo under `~/git` would lose (unpushed branches,
   uncommitted files, stashes, ignored files such as `.env`). Push it, or add its
   path to `~/.config/reset-backup/paths`.
2. Look through `~/Downloads` and local databases: neither is backed up unless listed.
3. Push this repo, and check that the Vitals and Circleback URLs in the mise config
   still download.
4. Quit your apps, open the encrypted `MacBackup.sparsebundle` on the external disk,
   then run `reset-backup` until it reports that every file matches. Files that a
   running app keeps writing to may still differ.
5. Eject the image and reopen it with the password as stored outside this Mac.
6. From another device, check access to the Apple ID, GitHub, 2FA codes and wallet
   recovery phrases.

## Day to day

```sh
mise dot add ~/.some-config   # manage a new file
mise dot status               # check the symlinks
mise upgrade                  # update bun and pnpm
mise use -g --pin node@latest # update node, which is pinned
```

Never commit secrets: this repo is public.
