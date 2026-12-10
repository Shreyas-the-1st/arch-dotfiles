<div align="center">

# ☕ arch-dotfiles

A warm, coffee-toned **Hyprland** setup on Arch Linux.

![Arch](https://img.shields.io/badge/OS-Arch_Linux-1793d1?logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-58e1ff)
![Theme](https://img.shields.io/badge/Theme-Coffee-6f4e37)

<!-- TODO: replace with your own screenshots (put them in an assets/ folder) -->
![Desktop](assets/desktop.png)

</div>

---

## ✨ What's inside

| Category | Tool |
| --- | --- |
| Window manager | [Hyprland](https://hyprland.org/) |
| Bar | Waybar |
| Launcher | Wofi |
| Notifications | Mako |
| Lock / idle / wallpaper | hyprlock, hypridle, hyprpaper |
| Terminal | Kitty |
| Shell prompt | Starship |
| Editor | Neovim (lazy.nvim), Neovide |
| Browser | Zen (custom `userChrome` + `user.js`) |
| Music | mpd, rmpc, cava |
| System info | fastfetch |
| Login manager | SDDM (`coffee-login` theme) |
| GTK / Qt theming | gtk-3.0, gtk-4.0, qt5ct, qt6ct, kdeglobals |

**Theme:** Coffee, shared across Hyprland (`coffee-theme.conf`), Kitty (`coffee.conf`) and SDDM (`coffee-login`).

---

## 📁 Structure

```
arch-dotfiles/
├── cava/          # audio visualizer
├── fastfetch/     # system info
├── gtk-3.0/       # GTK3 theme, settings, bookmarks
├── gtk-4.0/       # GTK4 theme, settings
├── hypr/          # Hyprland, hypridle, hyprlock, hyprpaper, coffee theme
├── kitty/         # terminal config + coffee colors
├── mako/          # notifications
├── mpd/           # music daemon
├── neovide/       # Neovim GUI
├── nvim/          # Neovim config (lazy.nvim)
├── qt5ct/ qt6ct/  # Qt theming
├── rmpc/          # TUI mpd client
├── sddm/          # login theme
├── starship/      # prompt
├── waybar/        # status bar
├── wofi/          # app launcher style
├── zen/           # Zen browser chrome + user.js
├── wallpapers/    # wallpapers
├── kdeglobals
├── install.sh
└── README.md
```

---

## 🚀 Installation

> ⚠️ **Back up your existing configs first.** The installer links or copies files into `~/.config` and may overwrite what's there.

### 1. Clone

```bash
git clone [https://github.com/Shreyas-the-1st/arch-dotfiles.git](https://github.com/Shreyas-the-1st/arch-dotfiles.git) ~/arch-dotfiles
cd ~/arch-dotfiles
```

### 2. Install dependencies

```bash
# Core
sudo pacman -S --needed hyprland hyprlock hypridle hyprpaper waybar wofi mako \
    kitty neovim starship fastfetch mpd cava qt5ct qt6ct sddm

# AUR (via paru/yay)
# TODO: list AUR packages, e.g. rmpc, neovide, zen-browser-bin
paru -S --needed rmpc neovide zen-browser-bin
```

<!-- TODO: add fonts (e.g. a Nerd Font), cursor theme, and icon theme you use -->

### 3. Run the installer

```bash
chmod +x install.sh
./install.sh
```

<!-- TODO: one line on what install.sh does: symlinks vs copies, which paths it touches, whether it installs packages -->

### 4. Manual steps

- **SDDM:** copy `sddm/coffee-login` to `/usr/share/sddm/themes/` and set it as the theme in `/etc/sddm.conf.d/`.
- **Zen browser:** copy `zen/chrome` and `zen/user.js` into your Zen profile folder.
- **mpd:** point `music_directory` in `mpd/mpd.conf` at your music folder, then `systemctl --user enable --now mpd`.
- **Wallpapers:** set the path in `hypr/hyprpaper.conf`.

---

## ⌨️ Keybinds

<!-- TODO: fill in from hyprland.conf -->

| Keys | Action |
| --- | --- |
| `SUPER + Enter` | Terminal |
| `SUPER + D` | Launcher |
| `SUPER + Q` | Close window |

---

## 🎨 Customization

- **Change colors:** edit `hypr/coffee-theme.conf` and `kitty/coffee.conf`.
- **Wallpaper:** drop an image into `wallpapers/` and update `hypr/hyprpaper.conf`.
- **Bar modules:** `waybar/config.jsonc` (layout) and `waybar/style.css` (look).

---

## 📝 Notes

- `hypr/` contains both `hyprland.conf` and `hyprland.lua`. <!-- TODO: say which one is active -->

---

## 🙏 Credits

<!-- TODO: link anything you borrowed from: themes, wallpapers, waybar/rofi configs, etc. -->

---

## 📜 License

<!-- TODO: add a LICENSE file (MIT is a common choice for dotfiles) -->
