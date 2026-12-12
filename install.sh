#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"
PACKAGES=(heimdall ytm-rs btop cava bragi fastfetch git gtk-3.0 gtk-4.0 hypr kitty mako mpd neovide nvim plasma qt5ct qt6ct rmpc starship walls waybar wofi zsh)

echo "==> Installing packages..."
sudo pacman -S --needed --noconfirm stow hyprpolkitagent brightnessctl
[ -f "$REPO_DIR/pkglist-native.txt" ] && sudo pacman -S --needed --noconfirm - < "$REPO_DIR/pkglist-native.txt"
if command -v yay >/dev/null 2>&1 && [ -f "$REPO_DIR/pkglist-aur.txt" ]; then
  yay -S --needed --noconfirm - < "$REPO_DIR/pkglist-aur.txt"
fi

echo "==> Backing up conflicts and stowing dotfiles..."
mkdir -p "$BACKUP_DIR" "$HOME/.config/mpd/playlists" "$HOME/Pictures/Screenshots" "$HOME/Music"
for t in .zshrc .zprofile .gitconfig .config/starship.toml .config/kdeglobals .config/btop/themes .config/cava .config/bragi .config/fastfetch .config/gtk-3.0 .config/gtk-4.0 .config/hypr .config/kitty .config/mako .config/mpd/mpd.conf .config/neovide .config/nvim .config/qt5ct .config/qt6ct .config/rmpc .config/waybar .local/share/ytm-rs/theme.conf .config/wofi Pictures/Wallpapers; do
  [ -e "$HOME/$t" ] && [ ! -L "$HOME/$t" ] && mkdir -p "$BACKUP_DIR/$(dirname "$t")" && mv "$HOME/$t" "$BACKUP_DIR/$t"
done
cd "$REPO_DIR" && stow -R -v -t "$HOME" "${PACKAGES[@]}"

echo "==> Applying themes, services, and Zen Browser..."
sed -i -E "s|/home/[^/]+/.config|$HOME/.config|g" "$HOME/.config/qt5ct/qt5ct.conf" "$HOME/.config/qt6ct/qt6ct.conf" 2>/dev/null || true
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface cursor-theme 'Kami-v2-MatteGray-Premium-HD' 2>/dev/null || true
command -v papirus-folders >/dev/null 2>&1 && papirus-folders -C brown --theme Papirus-Dark || true
systemctl --user enable --now mpd.service mpd-mpris.service 2>/dev/null || true

ZEN_BASE=$(ls -d "$HOME/.zen" "$HOME/.config/zen" 2>/dev/null | head -n 1 || true)
ZEN_DIR=$([ -n "$ZEN_BASE" ] && find "$ZEN_BASE" -maxdepth 1 -mindepth 1 -type d ! -name "Crash Reports" ! -name "Pending Pings" 2>/dev/null | head -n 1 || true)
if [ -n "$ZEN_DIR" ] && [ -d "$ZEN_DIR" ]; then
  cp -rf "$REPO_DIR/zen/user.js" "$REPO_DIR/zen/chrome" "$ZEN_DIR/"
fi
command -v hyprctl >/dev/null 2>&1 && hyprctl reload 2>/dev/null || true
echo "==> Done!"
