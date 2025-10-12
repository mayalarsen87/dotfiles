# dotfiles

my personal configs. bash, zsh, vim, tmux. nothing fancy.

```
git clone https://github.com/mayalarsen/dotfiles ~/.dotfiles
cd ~/.dotfiles
bash install.sh
```

install.sh symlinks things into `$HOME`. won't clobber existing files — it backs them up to `~/.dotfiles.bak/`.

## what's in here

- `bashrc` — prompt, aliases, path, pyenv init
- `zshrc` — same idea for zsh
- `vimrc` — minimal vim setup
- `tmux.conf` — prefix C-a, a couple of bindings
- `gitconfig` — user + a few aliases
- `install.sh` — symlink everything

## machine-local stuff

anything you don't want in the repo goes in `~/.bashrc.local` or `~/.zshrc.local`. both get sourced at the end.

tested on macos and a raspberry pi 4 running raspbian. the pi is where scriblet lives.
