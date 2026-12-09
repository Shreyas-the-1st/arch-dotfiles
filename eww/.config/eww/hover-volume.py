#!/usr/bin/env python3
import os, socket, subprocess, time

BTN_X = 1185
MON_W = 1280
SOCK = f"{os.environ.get('XDG_RUNTIME_DIR')}/hypr/{os.environ.get('HYPRLAND_INSTANCE_SIGNATURE')}/.socket.sock"

def get_cursor():
    try:
        with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as s:
            s.settimeout(0.2)
            s.connect(SOCK)
            s.sendall(b"cursorpos")
            out = s.recv(256).decode().strip()
    except Exception:
        out = subprocess.check_output(["hyprctl", "cursorpos"], text=True).strip()
    x_str, y_str = out.split(",")
    return int(x_str.strip()), int(y_str.strip())

def is_popup_open() -> bool:
    try:
        out = subprocess.check_output(["eww", "active-windows"], text=True, stderr=subprocess.DEVNULL)
        return "volume-popup" in out
    except Exception:
        return False

popup_open = is_popup_open()
leave_ticks = 0

while True:
    try:
        x, y = get_cursor()
        in_btn = (BTN_X - 45 <= x <= BTN_X + 45) and (0 <= y <= 44)
        in_popup_zone = (MON_W - 300 <= x <= MON_W) and (0 <= y <= 155)

        if not popup_open:
            if in_btn:
                subprocess.Popen(["eww", "open", "volume-popup"], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                popup_open = True
                leave_ticks = 0
        else:
            if in_btn or in_popup_zone:
                leave_ticks = 0
            else:
                leave_ticks += 1
                if leave_ticks >= 3:
                    if is_popup_open():
                        subprocess.Popen(["eww", "close", "volume-popup"], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                    popup_open = False
                    leave_ticks = 0
    except Exception:
        pass
    time.sleep(0.1)
