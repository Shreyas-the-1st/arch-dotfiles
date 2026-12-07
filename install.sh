#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config-backup-$(date +%Y%m%d-%H%M%S)"

echo "==> Installing official Arch packages..."
sudo pacman -S --needed --noconfirm \
  bluetui \
  hyprland hyprpaper hyprlock hypridle waybar kitty wofi mako \
  nemo file-roller p7zip unzip unrar gvfs gvfs-mtp tumbler ffmpegthumbnailer \
  zsh starship fastfetch neovim neovide ttf-jetbrains-mono-nerd \
  papirus-icon-theme xdg-desktop-portal-gtk gnome-themes-extra qt5ct qt6ct \
  libreoffice-fresh hunspell hunspell-en_us vlc ffmpeg evince loupe \
  playerctl mpd mpd-mpris rmpc cava \
  grim slurp swappy wl-clipboard cliphist pavucontrol btop

if command -v yay >/dev/null 2>&1; then
  echo "==> Installing AUR packages via yay..."
  yay -S --needed --noconfirm zen-browser-bin bibata-cursor-theme papirus-folders-git
else
  echo "!! 'yay' not found — skipping AUR packages (zen-browser-bin, bibata-cursor-theme, papirus-folders-git)."
fi

echo "==> Setting timezone to Asia/Kolkata and enabling NTP sync..."
sudo timedatectl set-timezone Asia/Kolkata 2>/dev/null || true
sudo timedatectl set-ntp true 2>/dev/null || true

echo "==> Backing up existing configs to $BACKUP_DIR..."
mkdir -p "$BACKUP_DIR" "$HOME/.config" "$HOME/.config/mpd/playlists" \
  "$HOME/Pictures/Wallpapers" "$HOME/Pictures/Screenshots" "$HOME/Music"

for d in cava fastfetch gtk-3.0 gtk-4.0 hypr kitty mako mpd neovide nvim qt5ct qt6ct rmpc waybar wofi; do
  [ -e "$HOME/.config/$d" ] && cp -rf "$HOME/.config/$d" "$BACKUP_DIR/"
  if [ -d "$REPO_DIR/$d" ]; then
    mkdir -p "$HOME/.config/$d"
    cp -rf "$REPO_DIR/$d/." "$HOME/.config/$d/"
  fi
done

for f in starship.toml kdeglobals; do
  [ -f "$HOME/.config/$f" ] && cp -f "$HOME/.config/$f" "$BACKUP_DIR/"
  [ -f "$REPO_DIR/$f" ] && cp -f "$REPO_DIR/$f" "$HOME/.config/"
done

echo "==> Deploying wallpapers and updating paths..."
if [ -d "$REPO_DIR/wallpapers" ] && [ -n "$(ls -A "$REPO_DIR/wallpapers" 2>/dev/null)" ]; then
  cp -f "$REPO_DIR/wallpapers/"* "$HOME/Pictures/Wallpapers/"
  for wp in "$HOME/Pictures/Wallpapers/"*; do
    fname="$(basename "$wp")"
    sed -i -E "s|(/home/[^/]+|~)/[^\"' )]+/$fname|$HOME/Pictures/Wallpapers/$fname|g" \
      "$HOME/.config/hypr/hyprpaper.conf" "$HOME/.config/hypr/hyprlock.conf" 2>/dev/null || true
  done
fi

sed -i -E "s|/home/[^/]+/.config|$HOME/.config|g" \
  "$HOME/.config/qt5ct/qt5ct.conf" "$HOME/.config/qt6ct/qt6ct.conf" 2>/dev/null || true

echo "==> Applying GTK, Qt, icon, and cursor themes..."
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark' 2>/dev/null || true
gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Amber' 2>/dev/null || true
command -v papirus-folders >/dev/null 2>&1 && papirus-folders -C brown --theme Papirus-Dark || true

echo "==> Enabling MPD and MPRIS user services..."
systemctl --user enable --now mpd.service mpd-mpris.service 2>/dev/null || true

echo "==> Configuring Zsh environment variables..."
touch "$HOME/.zshrc"
grep -q 'starship init zsh' "$HOME/.zshrc" || echo 'eval "$(starship init zsh)"' >> "$HOME/.zshrc"
grep -q 'ADW_DEBUG_COLOR_SCHEME' "$HOME/.zshrc" || echo 'export ADW_DEBUG_COLOR_SCHEME=prefer-dark' >> "$HOME/.zshrc"
grep -q 'SAL_USE_VCLPLUGIN' "$HOME/.zshrc" || echo 'export SAL_USE_VCLPLUGIN=gtk3' >> "$HOME/.zshrc"
grep -q 'QT_QPA_PLATFORMTHEME' "$HOME/.zshrc" || echo 'export QT_QPA_PLATFORMTHEME=qt5ct' >> "$HOME/.zshrc"

echo "==> Applying Zen Browser theme..."
CHROME_PATH=$(find "$HOME/.zen" "$HOME/.config/zen" -maxdepth 2 -name "chrome" -type d 2>/dev/null | head -n 1 || true)
if [ -n "$CHROME_PATH" ]; then
  ZEN_DIR=$(dirname "$CHROME_PATH")
elif [ -d "$HOME/.zen" ] \vert{}\vert{} [ -d "$HOME/.config/zen" ]; then
  ZEN_BASE=$(ls -d "$HOME/.zen" "$HOME/.config/zen" 2>/dev/null | head -n 1)
  ZEN_DIR=$(find "$ZEN_BASE" -maxdepth 1 -mindepth 1 -type d ! -name "Crash Reports" ! -name "Pending Pings" 2>/dev/null | head -n 1 || true)
else
  ZEN_DIR=""
fi

if [ -n "${ZEN_DIR:-}" ] && [ -d "$ZEN_DIR" ]; then
  cp -rf "$REPO_DIR/zen/user.js" "$REPO_DIR/zen/chrome" "$ZEN_DIR/"
  echo "    Applied Zen theme to: $ZEN_DIR"
else
  echo "!! Launch Zen Browser once to generate a profile, then re-run ./install.sh to apply the Zen theme."
fi

command -v hyprctl >/dev/null 2>&1 && hyprctl reload 2>/dev/null || true
echo "==> Done! Log out and back in (or reboot) for all environment variables to take effect."
