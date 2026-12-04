## ☕ arch-dotfiles

A cohesive, translucent **Espresso & Cortado** Hyprland rice for **Arch Linux**—built around frosted-glass compositor blur, Lua-configured Hyprland rules, and unified warm-roast accents across the shell, editor, file manager, and Zen Browser.

![Arch Linux](https://img.shields.io/badge/Arch_Linux-16110E?style=for-the-badge&logo=arch-linux&logoColor=E6D8CC)
![Hyprland](https://img.shields.io/badge/Hyprland-Lua_Config-9C7A63?style=for-the-badge&logo=wayland&logoColor=16110E)
![Zen Browser](https://img.shields.io/badge/Zen_Browser-Translucent_UI-4E3B32?style=for-the-badge&logo=firefox&logoColor=E6D8CC)
![Neovim](https://img.shields.io/badge/Neovim_%2F_Neovide-Coffee_Lua-B3927B?style=for-the-badge&logo=neovim&logoColor=16110E)

> **Tip:** Drop a desktop screenshot at `assets/preview.png` and uncomment the line below to showcase the setup on GitHub.
> <!-- ![Desktop Preview](assets/preview.png) -->

---

## 🎨 Coffee Palette

Every UI layer—from Wayland borders and terminal ANSI slots to GTK CSS and Tree-sitter highlights—shares a desaturated six-tone coffee palette:

| Role | Shade | Hex | Usage |
| :--- | :--- | :--- | :--- |
| **Base Background** | Espresso | `#16110E` | Terminal, Waybar, Neovim, Zen sidebar, GTK glass (`rgba(22, 17, 14, 0.58)`) |
| **Elevated Surface** | Dark Roast | `#231A16` | Floating popups, Mako notifications, Wofi input, Waybar modules |
| **Borders & Dividers** | Mocha | `#4E3B32` | Inactive borders, split separators, input outlines, selection highlights |
| **Primary Accent** | Cortado | `#9C7A63` | Active Hyprland border gradient, focused workspace pill, Zen & GTK accents |
| **Secondary Accent** | Warm Latte | `#B3927B` | Directories, functions, types, gradient highlight stops |
| **Foreground Text** | Cream | `#E6D8CC` | Primary typography, prompt username, crisp UI labels |

---

## 🛠️ Desktop Stack

| Component | Software | Configuration |
| :--- | :--- | :--- |
| **Window Manager** | Hyprland (Lua API) | `hypr/hyprland.lua`, `hypr/coffee-theme.conf` |
| **Wallpaper & Lock** | Hyprpaper & Hyprlock | `hypr/hyprpaper.conf`, `hypr/hyprlock.conf` |
| **Status Bar** | Waybar | `waybar/config.jsonc`, `waybar/style.css` |
| **Terminal** | Kitty | `kitty/kitty.conf`, `kitty/coffee.conf` (`0.78` background opacity) |
| **Shell Prompt** | Zsh + Starship | `starship.toml`, `starship/starship.toml` |
| **App Launcher** | Wofi | `wofi/style.css` |
| **Notifications** | Mako | `mako/config` |
| **File Manager** | Nemo (GTK3 / GTK4) | `gtk-3.0/gtk.css`, `gtk-4.0/gtk.css`, `kdeglobals` |
| **Editor & GUI** | Neovim & Neovide | `nvim/after/plugin/coffee.lua`, `neovide/` |
| **Web Browser** | Zen Browser | `zen/user.js`, `zen/chrome/userChrome.css`, `zen/chrome/userContent.css` |
| **System Info** | Fastfetch | `fastfetch/` |
| **Icons & Cursor** | Papirus-Dark + Bibata | Brown folder variant (`papirus-folders -C brown`) & `Bibata-Modern-Amber` |
| **Typography** | JetBrainsMono Nerd Font | System-wide terminal, bar, launcher, and editor font |

---

## ⌨️ Keybindings (`SUPER` = Windows Key)

| Shortcut | Action |
| :--- | :--- |
| `SUPER + Return` | Launch Kitty terminal |
| `SUPER + E` | Open Nemo file manager |
| `SUPER + D` | Open Wofi application launcher (`drun`) |
| `SUPER + R` | Launch RStudio |
| `SUPER + Q` | Close active window |
| `SUPER + V` | Toggle floating mode |
| `SUPER + P` | Toggle pseudo-tiling (`dwindle`) |
| `SUPER + J` | Toggle split orientation |
| `SUPER + L` | Lock session (`hyprlock`) |
| `SUPER + M` | Exit Hyprland session |
| `SUPER + Arrow Keys` | Move focus between windows |
| `SUPER + [1–0]` | Switch workspace (`1` through `10`) |
| `SUPER + SHIFT + [1–0]` | Move active window to workspace (`1` through `10`) |
| `SUPER + S` / `SUPER + SHIFT + S` | Toggle or send window to `magic` scratchpad |
| `SUPER + LMB / RMB` | Drag or resize floating windows |

---

## 📂 Repository Layout

```text
arch-dotfiles/
├── fastfetch/          # Custom coffee-toned Fastfetch config
├── gtk-3.0/            # Translucent espresso GTK3 stylesheet & settings
├── gtk-4.0/            # Translucent espresso GTK4/libadwaita overrides
├── hypr/               # Hyprland Lua config, blur/opacity rules, hyprpaper & hyprlock
├── kitty/              # Kitty main config + coffee.conf color & opacity override
├── mako/               # Notification daemon styling
├── neovide/            # Neovide GUI configuration
├── nvim/               # Neovim config + after/plugin/coffee.lua Tree-sitter overrides
├── starship/           # Starship prompt configuration
├── waybar/             # Status bar layout and CSS styling
├── wofi/               # Application launcher CSS styling
├── zen/                # Zen Browser user.js, userChrome.css & userContent.css
├── kdeglobals          # Qt/KDE color palette alignment
└── starship.toml       # Root Starship prompt config
```

---

## 🚀 Installation

### 1. Install Dependencies (Arch Linux)

```zsh
sudo pacman -S --needed hyprland hyprpaper hyprlock hypridle waybar kitty wofi mako \
  nemo starship fastfetch neovim neovide ttf-jetbrains-mono-nerd \
  papirus-icon-theme xdg-desktop-portal-gtk gnome-themes-extra

yay -S --needed zen-browser-bin bibata-cursor-theme papirus-folders-git
papirus-folders -C brown --theme Papirus-Dark
```

### 2. Clone & Deploy Configs

```zsh
git clone [https://github.com/Shreyas-the-1st/arch-dotfiles.git](https://github.com/Shreyas-the-1st/arch-dotfiles.git) ~/arch-dotfiles
cd ~/arch-dotfiles

cp -rf fastfetch gtk-3.0 gtk-4.0 hypr kitty mako neovide nvim waybar wofi ~/.config/
cp -f starship.toml kdeglobals ~/.config/
```

### 3. Apply Zen Browser Theme

```zsh
ZEN_PROFILE=$(find ~/.zen ~/.config/zen -maxdepth 1 -mindepth 1 -type d ! -name "Crash Reports" ! -name "Pending Pings" | head -n 1)
cp -rf ~/arch-dotfiles/zen/user.js ~/arch-dotfiles/zen/chrome "$ZEN_PROFILE/"
```

Restart Zen Browser and reload Hyprland (`hyprctl reload`) to apply the full frosted coffee environment.
