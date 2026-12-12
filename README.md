<div align="center">

# ☕ arch-dotfiles

A warm, espresso-toned **Hyprland** desktop environment on Arch Linux.

![Arch](https://img.shields.io/badge/OS-Arch_Linux-1793d1?logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-58e1ff)
![Config](https://img.shields.io/badge/Config-Lua-2c2d72?logo=lua&logoColor=white)
![Screensaver](https://img.shields.io/badge/Screensaver-Rust-dea584?logo=rust&logoColor=black)
![Theme](https://img.shields.io/badge/Theme-Espresso-6f4e37)

![Desktop](assets/desktop.png)

</div>

---

## 🎨 Espresso Palette

| Swatch | Hex | Role |
| --- | --- | --- |
| Deep Espresso | `#16110E` | Primary background, screensaver canvas |
| Dark Roast | `#231A16` | Secondary surfaces, bar and panels |
| Roasted Bean | `#4E3B32` | Borders, muted accents |
| Crema | `#9C7A63` | Mid-tone highlights, glyph scramble |
| Warm Latte | `#B3927B` | Settled ASCII art, secondary text |
| Steamed Foam | `#E6D8CC` | Primary foreground, active highlights |

---

## ✨ What's inside

| Category | Tool |
| --- | --- |
| Window manager | [Hyprland](https://hyprland.org/) (`hyprland.lua` via `hyprlua` + `hyprland.conf`) |
| Bar & widgets | Waybar, Bragi (Eww volume slider) |
| Launcher | Wofi |
| Notifications | Mako |
| Screensaver | Custom zero-dependency Rust + Kitty ASCII screensaver (`arch-screensaver`) |
| Lock / idle / wallpaper | `hyprlock`, `hypridle`, `hyprpaper` |
| Terminal | Kitty (`78%` opacity in sessions, opaque `#16110E` for screensaver) |
| Shell prompt | Starship |
| Editor | Neovim (`lazy.nvim` + Mason LSPs), Neovide |
| Browser | Zen Browser (custom `userChrome.css` + `user.js`) |
| Music & TUI tools | `mpd`, `rmpc`, `cava`, `btop`, `fastfetch`, floating `nmtui` & `bluetui` |
| Login manager | SDDM (`coffee-login` theme) |
| Cursor & font | `Kami-v2-MatteGray-Premium-HD` (size `24`), `JetBrains Mono` Nerd Font |
| GTK / Qt theming | `gtk-3.0`, `gtk-4.0`, `qt5ct`, `qt6ct`, `kdeglobals` |

---

## 📁 Structure

```text
arch-dotfiles/
├── bragi/                 # Bragi volume slider (.config/bragi/*.yuck, *.scss) & Rust daemon (.local/src)
├── heimdall/              # Heimdall Hyprland C IPC configurator (.local/src/heimdall.c)
├── ytm-rs/                # ytm-rs Espresso theme (.local/share/ytm-rs/theme.conf)
├── ytm-rs/                # ytm-rs Espresso theme (.local/share/ytm-rs/theme.conf)
├── cava/                  # audio visualizer
├── fastfetch/             # system info
├── gtk-3.0/               # GTK3 theme, cursor, settings, bookmarks
├── gtk-4.0/               # GTK4 theme, cursor, settings
├── hypr/                  # Hyprland (hyprland.lua, hyprland.conf), hypridle, hyprlock, hyprpaper, coffee theme
├── kitty/                 # terminal config + coffee colors
├── mako/                  # notifications
├── mpd/                   # music daemon
├── neovide/               # Neovim GUI
├── nvim/                  # Neovim config (lazy.nvim + Mason)
├── qt5ct/ qt6ct/          # Qt theming
├── rmpc/                  # TUI mpd client
├── screensaver/           # Rust ASCII screensaver source (.local/src) & banner (.config/screensaver)
├── sddm/                  # SDDM coffee-login theme
├── starship/              # shell prompt
├── waybar/                # status bar
├── wofi/                  # app launcher style
├── zen/                   # Zen browser chrome + user.js
├── wallpapers/            # desktop wallpapers
├── kdeglobals
├── install.sh
└── README.md
```

---

## 🖥️ Custom ASCII Screensaver

`screensaver/.local/src/arch-screensaver.rs` compiles into a lightweight native binary (`~/.local/bin/arch-screensaver`) with zero external crates:

- **Instant launch:** Spawns `kitty --config NONE --start-as=fullscreen` with espresso `-o` overrides to skip config parsing and prevent cursor-warp idle cancellation.
- **Native raw input:** Uses POSIX `termios` (`tcgetattr`/`cfmakeraw`) to exit immediately on any keypress or mouse click while ignoring terminal focus sequences.
- **Three animation modes (~40 FPS):** Cycles through cipher glyph decryption, 10-row vertical rain cascade, and a diagonal highlight wave across `~/.config/screensaver/arch.txt`.
- **Automated idle pipeline (`hypridle.conf`):**
  1. **4 min (`240s`):** Launches `arch-screensaver` fullscreen.
  2. **5 min (`300s`):** Closes the screensaver and locks the session via `hyprlock`.
  3. **6 min (`360s`):** Suspends the system (`systemctl suspend`).

---

## 🚀 Installation

> ⚠️ **Back up your existing configs first.** The installer links or copies files into `~/.config` and may overwrite existing configurations.

### 1. Clone

```bash
git clone [https://github.com/Shreyas-the-1st/arch-dotfiles.git](https://github.com/Shreyas-the-1st/arch-dotfiles.git) ~/arch-dotfiles
cd ~/arch-dotfiles
```

### 2. Install dependencies

```bash
# Official repositories
sudo pacman -S --needed hyprland hyprlock hypridle hyprpaper waybar wofi mako \
    kitty neovim starship fastfetch btop mpd cava qt5ct qt6ct sddm \
    rust ttf-jetbrains-mono-nerd networkmanager bluez-utils

# AUR (via paru/yay)
paru -S --needed rmpc neovide zen-browser-bin
```

### 3. Run the installer

```bash
chmod +x install.sh
./install.sh
```

### 4. Build the ASCII screensaver

```bash
mkdir -p ~/.local/bin ~/.local/src ~/.config/screensaver
cp screensaver/.local/src/arch-screensaver.rs ~/.local/src/arch-screensaver.rs
cp screensaver/.config/screensaver/arch.txt ~/.config/screensaver/arch.txt
rustc -O ~/.local/src/arch-screensaver.rs -o ~/.local/bin/arch-screensaver
```

### 5. Manual steps

- **Cursor theme (`Kami-v2-MatteGray-Premium-HD`):** Extract the theme into `~/.local/share/icons/`, ensure `XCURSOR_THEME,Kami-v2-MatteGray-Premium-HD` and `XCURSOR_SIZE,24` are set in `hypr/hyprland.lua`, and apply via `gsettings set org.gnome.desktop.interface cursor-theme 'Kami-v2-MatteGray-Premium-HD'`.
- **SDDM:** Copy `sddm/coffee-login` to `/usr/share/sddm/themes/` and set it as the active theme in `/etc/sddm.conf.d/`.
- **Zen Browser:** Copy `zen/chrome` and `zen/user.js` into your Zen profile directory.
- **mpd:** Point `music_directory` in `mpd/mpd.conf` to your music directory, then run `systemctl --user enable --now mpd`.
- **Wallpapers:** Set your wallpaper path in `hypr/hyprpaper.conf`.

---

## ⌨️ Keybinds

Full bindings are defined in `hypr/hyprland.lua`:

| Keys | Action |
| --- | --- |
| `SUPER + Enter` | Open Kitty terminal |
| `SUPER + D` | Open Wofi launcher |
| `SUPER + Q` | Close active window |

---

## 🎨 Customization

- **Colors:** Edit `hypr/coffee-theme.conf` and `kitty/coffee.conf`.
- **Screensaver art & timers:** Edit `~/.config/screensaver/arch.txt` for the ASCII banner and `hypr/hypridle.conf` for the `240s` / `300s` / `360s` timeouts.
- **Wallpaper:** Drop an image into `wallpapers/` and update `hypr/hyprpaper.conf`.
- **Status bar:** Edit `waybar/config.jsonc` (modules/layout) and `waybar/style.css` (espresso styling).

---

## 📝 Notes

- `hypr/` includes both `hyprland.lua` and `hyprland.conf`; **`hyprland.lua`** is the active configuration entry point.
