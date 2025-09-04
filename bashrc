# ~/.bashrc

case $- in
    *i*) ;;
    *) return;;
esac

HISTSIZE=5000
HISTFILESIZE=10000
HISTCONTROL=ignoreboth
shopt -s histappend
shopt -s checkwinsize

export EDITOR=vim
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# prompt: user@host cwd (git branch) $
parse_git_branch() {
    git branch 2>/dev/null | sed -n 's/^\* \(.*\)/ (\1)/p'
}
PS1='\[\e[32m\]\u@\h\[\e[0m\] \[\e[34m\]\w\[\e[35m\]$(parse_git_branch)\[\e[0m\] \$ '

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

# pyenv if present
if command -v pyenv >/dev/null 2>&1; then
    eval "$(pyenv init -)"
fi

[ -f ~/.bashrc.local ] && source ~/.bashrc.local
