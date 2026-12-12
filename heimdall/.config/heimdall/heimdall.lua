-- Minimal loader: delegates Hyprland configuration to ~/.local/bin/heimdall
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.on("hyprland.start", function()
  hl.exec_cmd("waybar")
  hl.exec_cmd("mako")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("$HOME/.local/bin/bragi")
  hl.exec_cmd("kitty")
end)

hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/heimdall")
