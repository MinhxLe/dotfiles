# dotfiles

Bare repo checked out into `$HOME`; manage it with the `dots` alias.

## macOS
```
xcode-select --install                     # Command Line Tools (git); wait for it to finish
git clone --bare https://github.com/MinhxLe/dotfiles.git $HOME/.dotfiles   # public, no auth
alias dots='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
dots config status.showUntrackedFiles no
dots checkout                              # move aside any file it says would be overwritten
~/.setup/bootstrap-macos.sh                # Homebrew + .setup/Brewfile, plugins; hides Linux-only files
```

## Arch
```
git clone --bare https://github.com/MinhxLe/dotfiles.git $HOME/.dotfiles   # public, no auth
alias dots='/usr/bin/git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
dots config status.showUntrackedFiles no
dots checkout
~/.setup/bootstrap.sh server               # machines = ~/.setup/packages/*.txt
```

To push over SSH later: `dots remote set-url origin git@github.com:MinhxLe/dotfiles.git`
