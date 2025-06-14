# ~/.zshrc

HISTFILE=~/.zsh_history
HISTSIZE=5000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt SHARE_HISTORY
setopt AUTO_CD
setopt PROMPT_SUBST

autoload -U colors && colors
autoload -Uz compinit && compinit

export EDITOR=vim
export PATH="$HOME/.local/bin:$PATH"

parse_git_branch() {
    git branch 2>/dev/null | sed -n 's/^\* \(.*\)/ (\1)/p'
}
PROMPT='%{$fg[green]%}%n@%m%{$reset_color%} %{$fg[blue]%}%~%{$fg[magenta]%}$(parse_git_branch)%{$reset_color%} %# '

alias ll='ls -lah'
alias la='ls -a'
alias ..='cd ..'
alias ...='cd ../..'
alias gs='git status'
alias gd='git diff'
alias gl='git log --oneline -20'
alias gco='git checkout'
alias gp='git pull'
alias py='python3'
alias venv='python3 -m venv .venv && source .venv/bin/activate'
alias serve='python3 -m http.server'

[ -f ~/.zshrc.local ] && source ~/.zshrc.local
