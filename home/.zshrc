# only wrap the commands that install packages, so apps don't run behind the proxy.
# the rest must not install what a script imports. bun ignores `auto` in ~/.bunfig.toml there. `bun0` skips both.
function bun {
  case "$1" in
    a|add|c|create|i|init|install|update|x) sfw bun "$@" ;;
    *) command bun --no-install "$@" ;;
  esac
}
function bun0 { command bun "$@"; }
alias bunx='sfw bunx'
function bunx0 { \bunx "$@"; }
alias cat='bat'
alias dotfiles='code ~/.dotfiles'
alias find='fd'
alias grep='rg'
alias ll='eza -lbhF --icons --git --sort=modified'
alias ls='eza --icons --git --group-directories-first'
unalias npm0 npx0 pnpm0 pnpx0 2>/dev/null
alias npm='sfw npm'
alias npx='sfw npx'
alias pnpm='sfw pnpm'
alias pnpx='sfw pnpx'
function npm0 { \npm "$@"; }
function npx0 { \npx "$@"; }
function pnpm0 { \pnpm "$@"; }
function pnpx0 { \pnpx "$@"; }
alias top='btm'
alias tree='eza --tree --icons'
alias yarn='sfw yarn'

if [ -f ~/.zshrc.work ]; then
    source ~/.zshrc.work
fi

# --- zsh ---

autoload -Uz compinit && compinit

HISTFILE="$HOME/.zsh_history"
HISTSIZE=1000000
SAVEHIST=1000000
setopt HIST_IGNORE_ALL_DUPS
setopt SHARE_HISTORY

# --- direnv ---

eval "$(direnv hook zsh)"

# --- fnm ---

command -v fnm &>/dev/null && eval "$(fnm env --use-on-cd)"

# --- fzf ---

source <(fzf --zsh)

# --- starship ---

eval "$(starship init zsh)"

# --- zoxide ---

export _ZO_DOCTOR=0
eval "$(zoxide init zsh --cmd cd)"
