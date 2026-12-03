# Arch Linux Dotfiles

Personal configuration files for my Arch Linux workstation, built around **Hyprland**, **Neovim**, and **Neovide**.

A minimal, keyboard-driven Linux environment focused on development, productivity, and customization.

## Environment

| Component | Software |
|---|---|
| Operating System | Arch Linux |
| Window Manager | Hyprland |
| Status Bar | Waybar |
| Terminal | Kitty |
| Application Launcher | Wofi |
| Notifications | Mako |
| Shell Prompt | Starship |
| System Information | Fastfetch |
| Editor | Neovim |
| GUI Editor | Neovide |
| Plugin Manager | Lazy.nvim |

## Repository Structure

```text
arch-dotfiles/
├── fastfetch/    # System information
├── hypr/         # Hyprland configuration
├── kitty/        # Terminal configuration
├── mako/         # Notification settings
├── neovide/      # Neovide configuration
├── nvim/         # Neovim and Lua configuration
├── waybar/       # Status bar configuration
├── wofi/         # Application launcher styling
├── starship.toml # Shell prompt configuration
├── README.md
└── .gitignore
```

## Neovim

A modular Lua-based configuration managed with Lazy.nvim.

Includes configurations for:

- LSP and language tooling
- Autocompletion
- Treesitter
- Formatting and linting
- Git integration
- Navigation and editor enhancements
- UI and colorschemes
- Bioinformatics language support

Plugin versions are tracked through `lazy-lock.json`.

## Installation

Clone the repository:

```bash
git clone https://github.com/Shreyas-the-1st/arch-dotfiles.git
cd arch-dotfiles
```

Back up existing configurations before installing.

Example:

```bash
cp -r ~/.config/nvim ~/.config/nvim.backup
cp -r nvim ~/.config/
```

Repeat selectively for the other components you want to use.

Install the required applications separately using your preferred package manager.

## Notes

- Configurations are tailored to my workstation.
- Some settings may require hardware or environment-specific adjustments.
- Not every application configuration is intended to be universally portable.
- Review configuration files before applying them to another system.

---

*Built, configured, and maintained on Arch Linux.*
