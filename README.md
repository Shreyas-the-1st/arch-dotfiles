# arch-dotfiles

<p align="center">
  <strong>ESPRESSO</strong>
  <br>
  A personal Arch Linux environment.
  <br><br>
  <em>Minimalism, functionality, and a little caffeine.</em>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/OS-Arch_Linux-1793D1?style=flat-square&logo=archlinux&logoColor=white" />
  <img src="https://img.shields.io/badge/WM-Hyprland-00A4FF?style=flat-square" />
  <img src="https://img.shields.io/badge/Editor-Neovim-57A143?style=flat-square&logo=neovim&logoColor=white" />
  <img src="https://img.shields.io/badge/Theme-Espresso-6F4E37?style=flat-square" />
</p>

---

## Overview

**arch-dotfiles** is my personal collection of configuration files for an Arch Linux workstation, built around Hyprland, Neovim, and a keyboard-driven workflow.

The environment combines a minimal desktop experience with a development-focused toolkit, prioritizing consistency, usability, and customization.

The visual identity is built around **Espresso**: dark roasted backgrounds, warm mocha surfaces, and cream-colored typography. The same design language extends across the desktop, terminal, login screen, and lockscreen.

This repository is continuously evolving alongside my transition towards daily-driving Arch Linux.

## Design Language

### Espresso — Theme Identity

A coffee-inspired interface built around warm, muted colors and restrained contrast.

| Role | Name | Hex |
|---|---|---|
| Background | Espresso | `#16110E` |
| Surface | Dark Roast | `#231A16` |
| Borders / Inactive | Mocha | `#4E3B32` |
| Active / Accent | Cortado | `#9C7A63` |
| Cursor / Hover | Warm Latte | `#B3927B` |
| Primary Text | Cream | `#E6D8CC` |

### Typography

- **Primary:** JetBrains Mono
- **Icons:** JetBrainsMono Nerd Font
- **Style:** Monospaced, minimal, and readable

The typography and palette are intended to remain consistent throughout the desktop environment.

## Desktop Environment

| Component | Software |
|---|---|
| Operating System | Arch Linux |
| Compositor | Hyprland |
| Display Manager | SDDM |
| Login Theme | `coffee-login` (custom QML) |
| Screen Locker | Hyprlock |
| Idle Management | Hypridle |
| Status Bar | Waybar |
| Application Launcher | Wofi |
| Notifications | Mako |
| Terminal | Kitty |
| Shell | Zsh |
| Shell Prompt | Starship |
| System Information | Fastfetch |
| Browser | Zen Browser |
| GTK Configuration | GTK 3 / GTK 4 |

### Login & Lock Screen

The login and lockscreen share the Espresso design language.

**SDDM — coffee-login**
- Custom QML-based login theme.
- Warm Latte login caret.
- Dark Espresso background.
- Consistent typography and visual spacing.

**Hyprlock**
- Matching lockscreen interface.
- Static `1920 × 1200` radial-roast wallpaper.
- Centered Arch Linux ASCII mark.
- Live status and hardware telemetry pills.
- Battery, Wi-Fi, and Bluetooth indicators.
- Consistent spacing and transition styling.

Both interfaces are designed around a shared visual system rather than independent themes.

## Development Environment

### Neovim

A modular, Lua-based Neovim configuration managed with **Lazy.nvim**.

The configuration is designed around programming, research, and everyday development.

Features include:

- Language Server Protocol (LSP) integration.
- Autocompletion.
- Treesitter syntax highlighting.
- Formatting and linting.
- Git integration.
- File navigation and editor enhancements.
- UI customization and colorschemes.
- Bioinformatics-oriented language support.

Plugin versions are tracked through `lazy-lock.json`.

### Neovide

A graphical frontend for Neovim, providing an alternative editing experience while retaining the underlying Neovim configuration.

### Development Focus

The environment is intended to support work across:

- Python
- R
- Lua
- Rust
- Bioinformatics and computational biology
- Scientific programming and data visualization

## Repository Structure

```text
arch-dotfiles/
│
├── fastfetch/              # System information configuration
├── gtk-3.0/                # GTK 3 appearance
├── gtk-4.0/                # GTK 4 appearance
│
├── hypr/                   # Hyprland, Hyprlock & Hypridle
├── kitty/                  # Terminal configuration
├── mako/                   # Notification styling
├── neovide/                # Neovide configuration
├── nvim/                   # Neovim Lua configuration
├── waybar/                 # Status bar modules and styling
├── wofi/                   # Application launcher
├── zen/                    # Zen Browser configuration
│
├── sddm/
│   └── coffee-login/       # Custom SDDM QML theme
│       ├── Main.qml
│       ├── theme.conf
│       ├── metadata.desktop
│       └── lockscreen.png
│
├── Pictures/
│   └── Wallpapers/
│       └── lockscreen.png  # Espresso lockscreen wallpaper
│
├── starship.toml           # Shell prompt configuration
├── kdeglobals              # KDE appearance settings
├── .gitignore
└── README.md
```

## Installation

> These configurations are primarily intended for my own Arch Linux workstation. Review the files and adapt paths or settings before applying them to another machine.

### 1. Clone the repository

```bash
git clone https://github.com/Shreyas-the-1st/arch-dotfiles.git ~/arch-dotfiles

cd ~/arch-dotfiles
```

### 2. Install core packages

```bash
sudo pacman -S --needed \
  hyprland hyprlock hypridle waybar wofi mako \
  kitty zsh starship fastfetch \
  neovim neovide \
  sddm qt6-svg qt6-declarative \
  ttf-jetbrains-mono ttf-jetbrains-mono-nerd
```

Some components may require additional packages or installation from the AUR.

### 3. Back up existing configurations

Before deploying anything, back up your existing configuration:

```bash
mkdir -p ~/.config-backup

cp -r ~/.config/hypr ~/.config-backup/ 2>/dev/null
cp -r ~/.config/nvim ~/.config-backup/ 2>/dev/null
```

Repeat for any other configurations you intend to replace.

### 4. Deploy configurations

The repository uses application-specific directories at its root.

For example:

```bash
mkdir -p ~/.config

cp -r hypr ~/.config/
cp -r kitty ~/.config/
cp -r mako ~/.config/
cp -r nvim ~/.config/
cp -r neovide ~/.config/
cp -r waybar ~/.config/
cp -r wofi ~/.config/
cp -r fastfetch ~/.config/
cp starship.toml ~/.config/
```

Deploy only the components you want to use.

### 5. Install the SDDM theme

Copy the custom theme:

```bash
sudo mkdir -p /usr/share/sddm/themes/coffee-login

sudo cp -r sddm/coffee-login/* \
  /usr/share/sddm/themes/coffee-login/
```

Configure SDDM:

```bash
sudo mkdir -p /etc/sddm.conf.d

sudo tee /etc/sddm.conf.d/theme.conf << 'EOF'
[Theme]
Current=coffee-login
EOF
```

Enable the display manager:

```bash
sudo systemctl enable sddm.service
```

**Note:** Enabling SDDM changes the graphical login startup behavior. Ensure your Hyprland session works before replacing your existing login configuration.

### 6. Deploy the wallpaper

```bash
mkdir -p ~/Pictures/Wallpapers

cp Pictures/Wallpapers/lockscreen.png \
  ~/Pictures/Wallpapers/
```

Make sure the wallpaper paths referenced in Hyprlock and SDDM match the deployed location.

## Testing

You can test individual components without restarting the entire system.

**Hyprlock**

```bash
hyprlock
```

**Hyprland configuration**

```bash
hyprctl reload
```

**SDDM theme preview**

```bash
sddm-greeter-qt6 --test-mode \
  --theme /usr/share/sddm/themes/coffee-login
```

**Waybar**

```bash
waybar
```

**Neovim**

```bash
nvim
```

## Philosophy

This repository is more than a collection of configuration files.

It's an ongoing effort to build a Linux environment that reflects how I work: keyboard-driven, development-oriented, minimal, and deliberately customized.

The goal is not to create the most elaborate rice, but an environment that feels cohesive and remains practical for everyday use.

**Built on Arch. Configured with intention. Best enjoyed with coffee.**

---

<p align="center">
  <strong>arch-dotfiles</strong>
  <br>
  <em>Maintained by Shreyas.</em>
  <br><br>
  <a href="https://github.com/Shreyas-the-1st">GitHub</a>
</p>
