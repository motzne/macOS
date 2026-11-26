#!/usr/bin/env bash
# Stellt die Dock-Anordnung wieder her (Stand: 2026-11-26)
set -euo pipefail

APPS=(
  "/System/Applications/System Settings.app"
  "/System/Applications/Utilities/Activity Monitor.app"
  "/Applications/Visual Studio Code.app"
  "/System/Applications/Utilities/Terminal.app"
  "/Applications/1Password.app"
  "/Applications/Brave Browser.app"
  "/Applications/Safari.app"
)
FOLDERS=(
  "$HOME/Downloads"
  "/Applications"
)

tile() { # $1 = Pfad, $2 = tile-type
  echo "<dict><key>tile-data</key><dict><key>file-data</key><dict><key>_CFURLString</key><string>$1</string><key>_CFURLStringType</key><integer>0</integer></dict></dict><key>tile-type</key><string>$2</string></dict>"
}

defaults write com.apple.dock persistent-apps -array
defaults write com.apple.dock persistent-others -array
for app in "${APPS[@]}"; do
  [[ -e $app ]] && defaults write com.apple.dock persistent-apps -array-add "$(tile "$app" file-tile)" || echo "Fehlt: $app"
done
for dir in "${FOLDERS[@]}"; do
  defaults write com.apple.dock persistent-others -array-add "$(tile "$dir" directory-tile)"
done

defaults write com.apple.dock orientation -string right
defaults write com.apple.dock tilesize -int 40

killall Dock
