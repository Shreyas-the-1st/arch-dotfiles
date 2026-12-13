hl.bind("SUPER + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind("SUPER + Escape", hl.dsp.exec_cmd("hyprlock -c ~/.config/hypr/hyprlock-standby.conf"))

hl.on("hyprland.start", function()
  hl.exec_cmd("waybar")
  hl.exec_cmd("mako")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("$HOME/.local/bin/bragi")
  hl.exec_cmd("kitty")
end)

hl.exec_cmd("sleep 0.3 && /home/shreyas/.local/bin/heimdall")
