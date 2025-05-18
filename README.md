# dotfiles

my personal configs. bash, zsh, vim, tmux. nothing fancy.

```
git clone https://github.com/mayalarsen/dotfiles ~/.dotfiles
cd ~/.dotfiles
bash install.sh
```

install.sh symlinks things into `$HOME`. won't clobber existing files — it backs them up to `~/.dotfiles.bak/`.

## what's in here

- `bashrc` — prompt, aliases, path
- `zshrc` — same idea for zsh
- `vimrc` — minimal vim setup
- `tmux.conf` — prefix C-a, a couple of bindings
- `gitconfig` — user + a few aliases
- `install.sh` — symlink everything

tested on macos and a raspberry pi running raspbian.
