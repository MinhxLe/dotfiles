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

# -- Rectangle (window snapping) -----------------------------------------------
# Quit first: Rectangle overwrites its prefs on exit.
killall Rectangle 2>/dev/null || true
R=com.knollsoft.Rectangle
optshift=655360   # modifierFlags: Option (524288) + Shift (131072)
rect_key() { defaults write $R "$1" -dict keyCode -int "$2" modifierFlags -int $optshift; }
rect_key leftHalf   4    # Opt+Shift+H
rect_key bottomHalf 38   # Opt+Shift+J
rect_key topHalf    40   # Opt+Shift+K
rect_key rightHalf  37   # Opt+Shift+L
rect_key maximize   3    # Opt+Shift+F
defaults write $R repeatedMaximizeRestoresPrevious -bool true  # Opt+Shift+F again = restore
defaults write $R alternateDefaultShortcuts -bool true         # skip first-run shortcut prompt
defaults write $R launchOnLogin -bool true
defaults write $R SUEnableAutomaticChecks -bool true

# -- apply ---------------------------------------------------------------------
/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u 2>/dev/null || true
killall Finder Dock 2>/dev/null || true
[ -d /Applications/Rectangle.app ] && open -a Rectangle
