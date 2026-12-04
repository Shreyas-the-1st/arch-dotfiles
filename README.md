# ☕ arch-dotfiles

A cohesive, translucent **Espresso & Cortado** Hyprland rice for **Arch Linux**—featuring frosted-glass compositor blur, Lua-configured Hyprland rules, a docked Waybar with live MPRIS media controls, and unified warm-roast theming across the terminal, editor, file manager, music stack, media/office apps, and Zen Browser.

![Arch Linux](https://img.shields.io/badge/Arch_Linux-16110E?style=for-the-badge&logo=arch-linux&logoColor=E6D8CC)
![Hyprland](https://img.shields.io/badge/Hyprland-Lua_Config-9C7A63?style=for-the-badge&logo=wayland&logoColor=16110E)
![Zen Browser](https://img.shields.io/badge/Zen_Browser-Frosted_UI-4E3B32?style=for-the-badge&logo=firefox&logoColor=E6D8CC)
![Neovim](https://img.shields.io/badge/Neovim_%2F_Neovide-Coffee_Lua-B3927B?style=for-the-badge&logo=neovim&logoColor=16110E)

---

## ⚡ One-Command Installation

Clone the repository and run `install.sh` to install all official and AUR dependencies, set `Asia/Kolkata` NTP time, back up existing configs, deploy every dotfile and wallpaper, enable `mpd` + `mpd-mpris`, and theme GTK, Qt, Neovide, and Zen Browser automatically:

```zsh
git clone [https://github.com/Shreyas-the-1st/arch-dotfiles.git](https://github.com/Shreyas-the-1st/arch-dotfiles.git) ~/arch-dotfiles
cd ~/arch-dotfiles
./install.sh
Note: On a brand-new install, launch Zen Browser once so it generates a profile directory, then re-run ./install.sh to apply user.js and chrome/.🎨 Coffee PaletteEvery layer of the desktop shares a desaturated six-tone coffee palette:RoleShadeHexUsageBase BackgroundEspresso#16110EKitty (0.78), Neovide (0.78), Waybar, Nemo (0.58), Zen sidebar (0.45)Elevated SurfaceDark Roast#231A16Floating popups, Waybar MPRIS pill, Mako alerts, Wofi input, Qt widgetsBorders & DividersMocha#4E3B32Inactive borders, Waybar bottom edge, split dividers, scrollbarsPrimary AccentCortado#9C7A63Active Hyprland border gradient, focused workspace pill, GTK/Qt/Zen accentsSecondary AccentWarm Latte#B3927BDirectories, functions, types, gradient highlight stopsForeground TextCream#E6D8CCPrimary typography, prompt username, high-contrast UI labels🛠️ Full Desktop & App StackComponentSoftwareConfigurationWindow ManagerHyprland (Lua API)hypr/hyprland.lua, hypr/coffee-theme.confWallpaper & LockHyprpaper & Hyprlockhypr/hyprpaper.conf, hypr/hyprlock.conf, wallpapers/Status BarWaybar (Top-Docked + MPRIS Pill)waybar/config.jsonc, waybar/style.cssTerminal & PromptKitty + Zsh + Starshipkitty/kitty.conf, kitty/coffee.conf, starship.tomlMusic & Visualizerrmpc + mpd + mpd-mpris + cavampd/mpd.conf, cava/config, rmpc/Launcher & AlertsWofi & Makowofi/style.css, mako/configFile ManagerNemo + GVFS + File Rollergtk-3.0/gtk.css, gtk-4.0/gtk.cssEditor & GUINeovim & Neovidenvim/after/plugin/coffee.lua, neovide/Web BrowserZen Browserzen/user.js, zen/chrome/userChrome.css, zen/chrome/userContent.cssMedia & OfficeVLC, LibreOffice, Evince, Loupeqt5ct/, qt6ct/, kdeglobals, GTK3 VCL backendScreenshots & ToolsGrim, Slurp, Swappy, Cliphist, BtopBound in hypr/hyprland.luaIcons, Cursor & FontPapirus-Dark (Brown), Bibata-Modern-Amber, JetBrainsMono Nerd FontConfigured via install.sh & hyprland.lua⌨️ Keybindings (SUPER = Windows Key)ShortcutActionSUPER + ReturnLaunch Kitty terminalSUPER + EOpen Nemo file managerSUPER + DOpen Wofi application launcher (drun)SUPER + SHIFT + MOpen rmpc terminal music player in KittySUPER + RLaunch RStudioSUPER + QClose active windowSUPER + VToggle floating modeSUPER + PToggle pseudo-tiling (dwindle)SUPER + JToggle split orientationPrint / SUPER + SHIFT + PRegion screenshot + Swappy annotation (Ctrl+C copies, Ctrl+S saves)SHIFT + PrintFull-screen screenshot saved to ~/Pictures/Screenshots/SUPER + LLock session (hyprlock)SUPER + MExit Hyprland sessionSUPER + Arrow KeysMove focus between windowsSUPER + [1–0]Switch workspace (1 through 10)SUPER + SHIFT + [1–0]Move active window to workspace (1 through 10)SUPER + S / SUPER + SHIFT + SToggle or move window to magic scratchpadSUPER + LMB / RMBDrag or resize floating windows📂 Repository LayoutPlaintextarch-dotfiles/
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
EOF
---

### 4. Stage, Rebase & Push the Complete Repository to GitHub
Commit everything in `~/arch-dotfiles`, rebase cleanly onto `origin/main` so all pending local commits merge smoothly, and push:

```zsh
