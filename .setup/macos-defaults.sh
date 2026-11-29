#!/usr/bin/env bash
# macOS settings. Run by bootstrap-macos.sh; safe to re-run.
# Key repeat takes effect after logging out and back in.
set -euo pipefail

# -- keyboard ------------------------------------------------------------------
defaults write -g KeyRepeat -int 2                    # fastest repeat UI allows (30ms)
defaults write -g InitialKeyRepeat -int 15            # shortest delay UI allows (225ms)
defaults write -g ApplePressAndHoldEnabled -bool false  # hold key = repeat, not accent popup

# Spotlight on Option+Space (frees Cmd+Space). Hotkey 64 = Spotlight search;
# params = (char ' ', keycode 49 = space, 524288 = Option)
defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add 64 \
  '<dict><key>enabled</key><true/><key>value</key><dict>
     <key>parameters</key><array><integer>32</integer><integer>49</integer><integer>524288</integer></array>
     <key>type</key><string>standard</string></dict></dict>'

# -- trackpad / mouse ----------------------------------------------------------
defaults write -g com.apple.swipescrolldirection -bool false  # natural scrolling off (traditional)

# -- Finder --------------------------------------------------------------------
defaults write com.apple.finder AppleShowAllFiles -bool true   # hidden files
defaults write -g AppleShowAllExtensions -bool true            # file extensions
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true

# -- Dock ----------------------------------------------------------------------
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0          # show immediately

# -- apply ---------------------------------------------------------------------
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true
killall Finder Dock 2>/dev/null || true
