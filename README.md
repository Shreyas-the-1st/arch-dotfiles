# ☕ arch-dotfiles

A cohesive, translucent **Espresso & Cortado** Hyprland rice for **Arch Linux**—featuring frosted-glass compositor blur, Lua-configured Hyprland rules, a top-docked Waybar with live MPRIS media controls, and unified warm-roast theming across the terminal, editor, file manager, music stack, media/office apps, and Zen Browser.

![Arch Linux](https://img.shields.io/badge/Arch_Linux-16110E?style=for-the-badge&logo=arch-linux&logoColor=E6D8CC)
![Hyprland](https://img.shields.io/badge/Hyprland-Lua_Config-9C7A63?style=for-the-badge&logo=wayland&logoColor=16110E)
![Zen Browser](https://img.shields.io/badge/Zen_Browser-Frosted_UI-4E3B32?style=for-the-badge&logo=firefox&logoColor=E6D8CC)
![Neovim](https://img.shields.io/badge/Neovim_%2F_Neovide-Coffee_Lua-B3927B?style=for-the-badge&logo=neovim&logoColor=16110E)

---

## ⚡ One-Command Installation

Clone the repository and run `install.sh` to install all official and AUR dependencies, configure `Asia/Kolkata` NTP time, back up existing configs, deploy every dotfile and wallpaper, enable `mpd` + `mpd-mpris`, and theme GTK, Qt, Neovide, and Zen Browser automatically:

```zsh
git clone [https://github.com/Shreyas-the-1st/arch-dotfiles.git](https://github.com/Shreyas-the-1st/arch-dotfiles.git) ~/arch-dotfiles
cd ~/arch-dotfiles
./install.sh
```

> **Note:** On a brand-new install, launch **Zen Browser** once so it generates a profile directory, then re-run `./install.sh` to apply `user.js` and `chrome/`.

---

## 🎨 Coffee Palette

Every layer of the desktop shares a desaturated six-tone coffee palette:

| Role | Shade | Hex | Usage |
| :--- | :--- | :--- | :--- |
| **Base Background** | Espresso | `#16110E` | Kitty (`0.78`), Neovide (`0.78`), Waybar, Nemo (`0.58`), Zen sidebar (`0.45`) |
| **Elevated Surface** | Dark Roast | `#231A16` | Floating popups, Waybar MPRIS pill, Mako alerts, Wofi input, Qt widgets |
| **Borders & Dividers** | Mocha | `#4E3B32` | Inactive borders, Waybar bottom edge, split dividers, scrollbars |
| **Primary Accent** | Cortado | `#9C7A63` | Active Hyprland border gradient, focused workspace pill, GTK/Qt/Zen accents |
| **Secondary Accent** | Warm Latte | `#B3927B` | Directories, functions, types, gradient highlight stops |
| **Foreground Text** | Cream | `#E6D8CC` | Primary typography, prompt username, high-contrast UI labels |

---

## 🛠️ Full Desktop & App Stack

| Component | Software | Configuration |
| :--- | :--- | :--- |
| **Window Manager** | Hyprland (Lua API) | `hypr/hyprland.lua`, `hypr/coffee-theme.conf` |
| **Wallpaper & Lock** | Hyprpaper & Hyprlock | `hypr/hyprpaper.conf`, `hypr/hyprlock.conf`, `wallpapers/` |
| **Status Bar** | Waybar (Top-Docked + MPRIS Pill) | `waybar/config.jsonc`, `waybar/style.css` |
| **Terminal & Prompt** | Kitty + Zsh + Starship | `kitty/kitty.conf`, `kitty/coffee.conf`, `starship.toml` |
| **Music & Visualizer** | `rmpc` + `mpd` + `mpd-mpris` + `cava` | `mpd/mpd.conf`, `cava/config`, `rmpc/` |
| **Launcher & Alerts** | Wofi & Mako | `wofi/style.css`, `mako/config` |
| **File Manager** | Nemo + GVFS + File Roller | `gtk-3.0/gtk.css`, `gtk-4.0/gtk.css` |
| **Editor & GUI** | Neovim & Neovide | `nvim/after/plugin/coffee.lua`, `neovide/` |
| **Web Browser** | Zen Browser | `zen/user.js`, `zen/chrome/userChrome.css`, `zen/chrome/userContent.css` |
| **Media & Office** | VLC, LibreOffice, Evince, Loupe | `qt5ct/`, `qt6ct/`, `kdeglobals`, GTK3 VCL backend |
| **Screenshots & Tools** | Grim, Slurp, Swappy, Cliphist, Btop | Bound in `hypr/hyprland.lua` |
| **Icons, Cursor & Font** | Papirus-Dark (Brown), Bibata-Modern-Amber, JetBrainsMono Nerd Font | Configured via `install.sh` & `hyprland.lua` |

---

## ⌨️ Keybindings (`SUPER` = Windows Key)

| Shortcut | Action |
| :--- | :--- |
| `SUPER + Return` | Launch Kitty terminal |
| `SUPER + E` | Open Nemo file manager |
| `SUPER + D` | Open Wofi application launcher (`drun`) |
| `SUPER + SHIFT + M` | Open `rmpc` terminal music player in Kitty |
| `SUPER + R` | Launch RStudio |
| `SUPER + Q` | Close active window |
| `SUPER + V` | Toggle floating mode |
| `SUPER + P` | Toggle pseudo-tiling (`dwindle`) |
| `SUPER + J` | Toggle split orientation |
| `Print` / `SUPER + SHIFT + P` | Region screenshot + Swappy annotation (`Ctrl+C` copies, `Ctrl+S` saves) |
| `SHIFT + Print` | Full-screen screenshot saved to `~/Pictures/Screenshots/` |
| `SUPER + L` | Lock session (`hyprlock`) |
| `SUPER + M` | Exit Hyprland session |
| `SUPER + Arrow Keys` | Move focus between windows |
| `SUPER + [1–0]` | Switch workspace (`1` through `10`) |
| `SUPER + SHIFT + [1–0]` | Move active window to workspace (`1` through `10`) |
| `SUPER + S` / `SUPER + SHIFT + S` | Toggle or move window to `magic` scratchpad |
| `SUPER + LMB / RMB` | Drag or resize floating windows |

---

## 📂 Repository Layout

```text
arch-dotfiles/
├── install.sh          # Automated package installer, timezone setup, path normalizer & deployer
├── README.md           # Documentation & setup guide
├── cava/               # Coffee-gradient terminal audio visualizer config
├── fastfetch/          # Coffee-toned Fastfetch configuration
├── gtk-3.0/            # Translucent espresso GTK3 CSS & settings
├── gtk-4.0/            # Translucent espresso GTK4/libadwaita CSS & settings
├── hypr/               # Hyprland Lua config, blur/opacity rules, hyprpaper & hyprlock
├── kitty/              # Kitty config + coffee.conf color & opacity overrides
├── mako/               # Notification daemon styling
├── mpd/                # Music Player Daemon config (PipeWire + FIFO visualizer output)
├── neovide/            # Neovide GUI configuration
├── nvim/               # Neovim config + after/plugin/coffee.lua (with 0.78 Neovide opacity)
├── qt5ct/              # Qt5 QPalette color scheme (coffee.conf) & QSS stylesheet (coffee.qss)
├── qt6ct/              # Qt6 QPalette & stylesheet alignment
├── rmpc/               # Rust MPD client configuration
├── starship/           # Starship prompt configuration
├── wallpapers/         # Desktop & lockscreen wallpapers
├── waybar/             # Top-docked status bar layout, MPRIS pill & CSS styling
├── wofi/               # Application launcher CSS styling
├── zen/                # Zen Browser user.js, userChrome.css & userContent.css
├── kdeglobals          # Qt/KDE color palette alignment
└── starship.toml       # Root Starship prompt config
```
