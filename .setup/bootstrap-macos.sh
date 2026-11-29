#!/usr/bin/env bash
# Set up a Mac after checking out the dotfiles (see ~/README.md). Safe to re-run.
#   ~/.setup/bootstrap-macos.sh
# Installs Homebrew + Brewfile, hides Linux-only files, shell/tmux/nvim plugins.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)

step() { printf '\n==> %s\n' "$*"; }
dots() { git --git-dir="$HOME/.dotfiles" --work-tree="$HOME" "$@"; }

[ "$(uname)" = Darwin ] || { echo "macOS only; on Arch use ~/.setup/bootstrap.sh" >&2; exit 1; }

step "Command Line Tools"
if ! xcode-select -p >/dev/null 2>&1; then
  xcode-select --install
  echo "    finish the install dialog, then re-run this script"
  exit 1
fi

step "Homebrew"
[ -x /opt/homebrew/bin/brew ] ||
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"   # .zshrc does this for new shells

step "Packages"
brew bundle --file "$here/Brewfile"

step "Hide Linux-only files"
dots sparse-checkout set --no-cone '/*' '!/.config/i3/' '!/.config/polybar/' '!/.setup/packages/'

step "macOS settings"
"$here/macos-defaults.sh"

step "oh-my-zsh"
# clone directly: the official installer overwrites ~/.zshrc
[ -d ~/.oh-my-zsh ] || git clone -q --depth 1 https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh

step "tmux plugins"
[ -d ~/.tmux/plugins/tpm ] || git clone -q --depth 1 https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
~/.tmux/plugins/tpm/bin/install_plugins >/dev/null

step "Neovim plugins"
# restore = install the versions pinned in lazy-lock.json (sync would update them)
nvim --headless "+Lazy! restore" +qa

step "Done. Manual steps (macOS won't let a script do these):"
cat <<'EOF'
    - Log out and back in (key repeat settings)
    - Karabiner: System Settings > General > Login Items & Extensions >
      Driver Extensions (click the (i)) > enable Karabiner-DriverKit-VirtualHIDDevice;
      then Privacy & Security > Input Monitoring > enable Karabiner-Core-Service
    - Rectangle: Privacy & Security > Accessibility > enable Rectangle
    - Tailscale: open the app and sign in
    - Open a new terminal (kitty) to load the shell config
EOF
