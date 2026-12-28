# Built on zsh4humans: https://github.com/romkatv/zsh4humans/blob/v5/README.md
# Update it manually with `z4h update`.
zstyle ':z4h:'                auto-update            'no'
zstyle ':z4h:bindkey'         keyboard               'mac'
zstyle ':z4h:'                start-tmux             no
zstyle ':z4h:'                term-shell-integration 'yes'
zstyle ':z4h:autosuggestions' forward-char           'accept'  # Right arrow accepts the whole suggestion
zstyle ':z4h:fzf-complete'    recurse-dirs           'no'
zstyle ':z4h:direnv'          enable                 'no'
zstyle ':z4h:ssh:*'           enable                 'no'      # don't copy z4h to remote hosts

# Catppuccin Frappe for every fzf menu (Tab, Ctrl+R, Option+R).
zstyle ':z4h:*' fzf-flags \
  '--color=fg:#c6d0f5,hl:#e78284,fg+:#c6d0f5,bg+:#414559,hl+:#e78284' \
  '--color=info:#ca9ee6,prompt:#ca9ee6,pointer:#f2d5cf,marker:#babbf1,spinner:#f2d5cf,header:#e78284'

# Fail fast on typos. Defined before `z4h init`, this stops z4h from asking
# Homebrew which formula provides the command (up to 3s).
command_not_found_handler() { print -ru2 -- "zsh: command not found: $1"; return 127 }

# Nothing below this line can read from or print to the terminal during startup.
z4h init || return

# --- Environment
export LANG=en_US.UTF-8
export EDITOR=nvim VISUAL=nvim
export GPG_TTY=$TTY
export XDG_CONFIG_HOME=~/.config
export BUN_INSTALL=~/.bun
export PNPM_HOME=~/Library/pnpm
path=(/opt/homebrew/opt/rustup/bin ~/.blood/bin $PNPM_HOME ~/.local/bin $BUN_INSTALL/bin $path)

# --- Options
setopt glob_dots     # no special treatment for file names with a leading dot
setopt no_auto_menu  # require an extra TAB press to open the completion menu

# --- Keys
z4h bindkey undo Ctrl+/   Shift+Tab
z4h bindkey redo Option+/

z4h bindkey z4h-cd-back    Shift+Left   # previous directory
z4h bindkey z4h-cd-forward Shift+Right  # next directory
z4h bindkey z4h-cd-up      Shift+Up     # parent directory
z4h bindkey z4h-cd-down    Shift+Down   # child directory

# Ctrl+X Ctrl+E: edit the current command in nvim.
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# Ctrl+Z: back into the suspended program; with text typed, set it aside first.
fg-or-stash() {
  if [[ -z $BUFFER ]]; then
    BUFFER=' fg'
    zle accept-line
  else
    zle push-input
  fi
}
zle -N fg-or-stash
z4h bindkey fg-or-stash Ctrl+Z

# --- Aliases
alias g='git'
alias gps='git ps'
alias cl='claude --permission-mode bypassPermissions'
alias cr='claude --permission-mode bypassPermissions --resume'
alias inf='infisical run --env=dev --'
alias vi='nvim'
alias :z='zed .'
alias oo='open .'
alias reload='exec zsh'

alias ls='eza -a --group-directories-first'
alias ll='ls -l --git'
alias tree='tree -a -I .git'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias cd..='cd ..'
alias \$=''  # lets you paste commands that start with "$ "

# --- Functions
mcd() { mkdir -p -- "$1" && cd -- "$1" }
# clone <url> [dir] [git options]: clone a repo, then enter it.
clone() {
  local url=${1%/} dir
  dir=${${url##*[/:]}%.git}
  [[ -n $2 && $2 != -* ]] && dir=$2
  git clone --recursive "$@" && cd -- "$dir"
}
ghv() { gh repo view --web --branch "$(git branch --show-current)" }
md2pdf() { pandoc "$1" -o "${1%.md}.pdf" --pdf-engine=typst --include-before-body="$HOME/.config/md2pdf/style.typ" "${@:2}"; }

# doctor: list what differs from the dotfiles. Changes nothing.
doctor() {
  # mise calls these two missing when it did not install them itself, so look for the apps.
  mise bootstrap status | grep -Ev '  (set|applied|installed)[[:space:]]*$|^Last applied|macos-app:(circleback|vitals)@'
  ls -d /Applications/{Circleback,Vitals}.app >/dev/null
  brew bundle check --verbose --no-upgrade --file ~/.dotfiles/Brewfile
}

# --- Tools
[[ -s ~/.bun/_bun ]] && source ~/.bun/_bun
eval "$(zoxide init zsh --cmd cd)"
alias z=cd
eval "$(mise activate zsh)"  # keep last so its tools come first in PATH
