<div align="center">

# ☕ arch-dotfiles

A warm, espresso-toned **Hyprland** desktop environment on Arch Linux.

![Arch](https://img.shields.io/badge/OS-Arch_Linux-1793d1?logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/WM-Hyprland-58e1ff)
![IPC](https://img.shields.io/badge/IPC-C11-a8b9cc?logo=c&logoColor=black)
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
| Window manager & IPC | [Hyprland](https://hyprland.org/) (`heimdall` C11 IPC configurator + `heimdall.lua` / `hyprland.lua` via `hyprlua`) |
| Bar & widgets | Waybar, Bragi (Eww volume/mute HUD with `水` / `黙` kanji states) |
| Launcher | Wofi |
| Notifications | Mako |
| Screensaver | Custom zero-dependency Rust + Kitty ASCII screensaver (`arch-screensaver`) |
| Lock / idle / wallpaper | `hyprlock`, `hypridle`, `hyprpaper` |
| Terminal | Kitty (`78%` opacity in sessions, opaque `#16110E` for screensaver, instant window close) |
| Shell & prompt | Zsh (`.zprofile` session exports) + Starship |
| Editor | Neovim (`lazy.nvim` + Mason LSPs), Neovide |
| Browser & memory | Zen Browser (`userChrome.css` + Fission process-capped `user.js`) + `4G` `zstd` `zram` swap |
| Music & TUI tools | `ytm-rs` (Espresso theme), `mpd`, `rmpc`, `cava`, `btop`, `fastfetch`, floating `nmtui` & `bluetui` |
| Login manager | SDDM (`coffee-login` theme) + `systemd` `environment.d` session loader |
| Cursor & font | `Kami-v2-MatteGray-Premium-HD` (size `24` via `HYPRCURSOR` & `XCURSOR`), `JetBrains Mono` Nerd Font |
| GTK / Qt theming | `gtk-3.0`, `gtk-4.0`, `plasma`, `qt5ct`, `qt6ct` |

---

## 📁 Structure

```text
arch-dotfiles/
├── bragi/                 # Bragi Eww volume/mute HUD (.config/bragi/*.yuck, *.scss) & Rust daemon (.local/src)
├── btop/                  # System monitor theme & config
├── cava/                  # Audio visualizer
├── fastfetch/             # System info
├── git/                   # Git configuration
├── gtk-3.0/               # GTK3 theme, cursor, settings, bookmarks
├── gtk-4.0/               # GTK4 theme, cursor, settings
├── heimdall/              # Heimdall C11 IPC configurator (.local/src/heimdall.c) & Lua loader (.config/heimdall)
├── hypr/                  # Hyprland fallback loader (hyprland.lua), hypridle, hyprlock, hyprpaper, coffee theme
├── kitty/                 # Terminal config + coffee colors
├── mako/                  # Notifications
├── mpd/                   # Music daemon
├── neovide/               # Neovim GUI
├── nvim/                  # Neovim config (lazy.nvim + Mason)
├── plasma/ qt5ct/ qt6ct/  # Qt & KDE theming
├── rmpc/                  # TUI mpd client
├── screensaver/           # Rust ASCII screensaver source (.local/src) & banner (.config/screensaver)
├── sddm/                  # SDDM coffee-login theme
├── starship/              # Shell prompt
├── walls/                 # Desktop wallpapers
├── waybar/                # Status bar
├── wofi/                  # App launcher style
├── ytm-rs/                # ytm-rs Espresso theme (.local/share/ytm-rs/theme.conf)
├── zen/                   # Zen Browser chrome + Fission-capped user.js
├── zsh/                   # Zsh profile & environment exports
├── install.sh             # GNU Stow deployment script
├── pkglist-native.txt     # Official Arch repository package list
├── pkglist-aur.txt        # AUR package list
└── README.md
```

---

## ⚡ Heimdall C IPC & Synchronized Animations

Hyprland is configured dynamically over `hyprlua`'s IPC socket using a compiled C11 binary (`~/.local/bin/heimdall`):

- **Async SDDM startup:** `HYPRLAND_CONFIG` points to `~/.config/heimdall/heimdall.lua` (with `hypr/hyprland.lua` kept in sync as fallback), exported via `~/.config/environment.d/hyprland.conf` and `zsh/.zprofile`. Once Hyprland initializes, `hl.exec_cmd("sleep 0.3 && /home/shreyas/.local/bin/heimdall")` applies monitors, environment variables, rules, keybinds, and background daemons (`waybar`, `mako`, `hyprpaper`, `hypridle`, `bragi`).
- **Lockstep window & border motion:** `border`, `windows`, `windowsIn`, `windowsOut`, `windowsMove`, `fadeIn`, `fadeOut`, and `fade` are synchronized to `speed = 3.2` (`320ms`) with the `easeOutQuint` curve (`popin 90%`) so window borders and client surfaces resize and fade together without borders leading ahead.
- **Unified cursor enforcement:** `Kami-v2-MatteGray-Premium-HD` (`24px`) is exported across both `HYPRCURSOR_THEME` and `XCURSOR_THEME` in `environment.d` and reinforced at runtime via `hyprctl setcursor`.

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

> ⚠️ **Back up your existing configs first.** `install.sh` uses GNU `stow` to symlink packages into `~` and `~/.config`.

### 1. Clone

```bash
git clone [https://github.com/Shreyas-the-1st/arch-dotfiles.git](https://github.com/Shreyas-the-1st/arch-dotfiles.git) ~/arch-dotfiles
cd ~/arch-dotfiles
```

### 2. Install dependencies

```bash
# Official repositories
sudo pacman -S --needed - < pkglist-native.txt

# AUR (via paru/yay)
paru -S --needed - < pkglist-aur.txt
```

### 3. Deploy symlinks & compile native binaries

```bash
chmod +x install.sh
./install.sh

# Build Heimdall (Hyprland C IPC configurator)
mkdir -p ~/.local/bin ~/.local/src
gcc -std=c11 -O2 -Wall -Wextra -Werror ~/.local/src/heimdall.c -o ~/.local/bin/heimdall

# Build ASCII screensaver
rustc -O ~/.local/src/arch-screensaver.rs -o ~/.local/bin/arch-screensaver
```

### 4. Session environment & manual steps

- **SDDM session environment (`~/.config/environment.d/hyprland.conf`):**
  ```ini
  HYPRLAND_CONFIG=/home/shreyas/.config/heimdall/heimdall.lua
  XCURSOR_THEME=Kami-v2-MatteGray-Premium-HD
  XCURSOR_SIZE=24
  HYPRCURSOR_THEME=Kami-v2-MatteGray-Premium-HD
  HYPRCURSOR_SIZE=24
  PATH=/home/shreyas/.local/bin:/usr/local/sbin:/usr/local/bin:/usr/bin:/bin
  ```
- **Cursor theme (`Kami-v2-MatteGray-Premium-HD`):** Extract into `~/.local/share/icons/` and run `gsettings set org.gnome.desktop.interface cursor-theme 'Kami-v2-MatteGray-Premium-HD'`.
- **SDDM:** Copy `sddm/coffee-login` to `/usr/share/sddm/themes/` and set it as the active theme in `/etc/sddm.conf.d/`.
- **Zen Browser:** Symlink or copy `zen/chrome` and `zen/user.js` (caps `dom.ipc.processCount.webIsolated` to reduce RAM usage) into your active Zen profile directory.
- **Zram swap:** Enable `zram-generator` (`4G` `zstd`) for compressed in-memory swap.
- **mpd & wallpapers:** Point `music_directory` in `mpd/mpd.conf` to your music library (`systemctl --user enable --now mpd`), and set your wallpaper path in `hypr/hyprpaper.conf`.

---

## ⌨️ Keybinds

Full bindings are defined in `heimdall/.local/src/heimdall.c` and `heimdall/.config/heimdall/heimdall.lua`:

| Keys | Action |
| --- | --- |
| `SUPER + Enter` | Open Kitty terminal |
| `SUPER + D` | Open Wofi launcher |
| `SUPER + Q` | Close active window |
| `SUPER + L` | Lock screen (`hyprlock`) |
| `SUPER + E` | Open Nemo file manager |
| `SUPER + Y` | Launch `ytm-rs` |
| `SUPER + SHIFT + M` | Open `rmpc` in Kitty |
| `SUPER + V` / `SUPER + F` | Toggle floating / fullscreen |
| `Print` / `SUPER + SHIFT + P` | Area screenshot (`grim` + `slurp` + `swappy`) |
| `XF86AudioMute` | Toggle mute & Bragi kanji HUD (`水` / `黙`) |

---

## 🎨 Customization

- **Borders, animations, rules & binds:** Edit `heimdall/.local/src/heimdall.c`, recompile `~/.local/bin/heimdall`, and run `~/.local/bin/heimdall` to apply live.
- **Colors:** Edit `hypr/coffee-theme.conf` and `kitty/coffee.conf`.
- **Screensaver art & timers:** Edit `~/.config/screensaver/arch.txt` for the ASCII banner and `hypr/hypridle.conf` for the `240s` / `300s` / `360s` timeouts.
- **Wallpaper:** Drop an image into `walls/` and update `hypr/hyprpaper.conf`.
- **Status bar & audio HUD:** Edit `waybar/config.jsonc` and `waybar/style.css` for Waybar, or `bragi/.config/bragi/bragi.yuck` for the `水` / `黙` mute glyphs.

---

## 📝 Notes

- `heimdall/.config/heimdall/heimdall.lua` is the primary Hyprland entry point via `HYPRLAND_CONFIG`, with `hypr/.config/hypr/hyprland.lua` kept identical as a fallback.
