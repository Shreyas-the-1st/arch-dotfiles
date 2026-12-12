if [[ -z "$WAYLAND_DISPLAY" && -z "$DISPLAY" && "$(tty)" == "/dev/tty1" ]]; then
    if command -v start-hyprland >/dev/null 2>&1; then
        exec start-hyprland
    else
        exec Hyprland
    fi
fi


# Added by Antigravity CLI installer
export PATH="/home/shreyas/.local/bin:$PATH"
export HYPRLAND_CONFIG="$HOME/.config/heimdall/heimdall.lua"
