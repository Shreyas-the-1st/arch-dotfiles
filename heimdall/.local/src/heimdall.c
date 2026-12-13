#define _POSIX_C_SOURCE 200809L

#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>

static int write_all(int fd, const char *buf, size_t len) {
    size_t sent = 0;
    while (sent < len) {
        ssize_t n = write(fd, buf + sent, len - sent);
        if (n < 0) {
            if (errno == EINTR) {
                continue;
            }
            return -1;
        }
        sent += (size_t)n;
    }
    return 0;
}

static int send_eval(const char *sock_path, const char *label, const char *lua) {
    int fd = socket(AF_UNIX, SOCK_STREAM, 0);
    if (fd < 0) {
        fprintf(stderr, "heimdall [%s]: socket() failed: %s\n", label, strerror(errno));
        return -1;
    }

    struct sockaddr_un addr;
    memset(&addr, 0, sizeof(addr));
    addr.sun_family = AF_UNIX;
    int path_len = snprintf(addr.sun_path, sizeof(addr.sun_path), "%s", sock_path);
    if (path_len < 0 || (size_t)path_len >= sizeof(addr.sun_path)) {
        fprintf(stderr, "heimdall [%s]: socket path exceeds sun_path limit\n", label);
        close(fd);
        return -1;
    }

    if (connect(fd, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
        fprintf(stderr, "heimdall [%s]: connect(%s) failed: %s\n", label, sock_path, strerror(errno));
        close(fd);
        return -1;
    }

    if (write_all(fd, "eval ", 5) < 0 || write_all(fd, lua, strlen(lua)) < 0) {
        fprintf(stderr, "heimdall [%s]: write failed: %s\n", label, strerror(errno));
        close(fd);
        return -1;
    }

    shutdown(fd, SHUT_WR);

    char reply[4096];
    size_t total = 0;
    while (total + 1 < sizeof(reply)) {
        ssize_t r = read(fd, reply + total, sizeof(reply) - 1 - total);
        if (r < 0) {
            if (errno == EINTR) {
                continue;
            }
            fprintf(stderr, "heimdall [%s]: read failed: %s\n", label, strerror(errno));
            close(fd);
            return -1;
        }
        if (r == 0) {
            break;
        }
        total += (size_t)r;
    }
    reply[total] = '\0';
    close(fd);

    while (total > 0 && (reply[total - 1] == '\n' || reply[total - 1] == '\r' ||
                         reply[total - 1] == ' '  || reply[total - 1] == '\t')) {
        reply[--total] = '\0';
    }

    if (strcmp(reply, "ok") != 0 && strstr(reply, "overshadowed by a previous gesture") == NULL) {
        fprintf(stderr, "heimdall [%s]: Hyprland returned: %s\n", label, reply);
        return -1;
    }
    return 0;
}

static int send_list(const char *sock_path, const char *label, const char *const *items, size_t count) {
    for (size_t i = 0; i < count; i++) {
        if (send_eval(sock_path, label, items[i]) < 0) {
            return -1;
        }
    }
    return 0;
}

#define ARRAY_LEN(arr) (sizeof(arr) / sizeof((arr)[0]))

int main(void) {
    const char *runtime = getenv("XDG_RUNTIME_DIR");
    const char *sig = getenv("HYPRLAND_INSTANCE_SIGNATURE");
    if (!runtime || !sig) {
        fprintf(stderr, "heimdall error: XDG_RUNTIME_DIR or HYPRLAND_INSTANCE_SIGNATURE is not set\n");
        return EXIT_FAILURE;
    }

    char sock_path[256];
    int n = snprintf(sock_path, sizeof(sock_path), "%s/hypr/%s/.socket.sock", runtime, sig);
    if (n < 0 || (size_t)n >= sizeof(sock_path)) {
        fprintf(stderr, "heimdall error: socket path too long\n");
        return EXIT_FAILURE;
    }

    static const char *const env_and_monitors[] = {
        "hl.monitor({ output = \"\", mode = \"preferred\", position = \"auto\", scale = \"auto\" })",
        "hl.env(\"XCURSOR_SIZE\", \"24\")",
        "hl.env(\"HYPRCURSOR_SIZE\", \"24\")",
        "hl.env(\"XCURSOR_THEME\", \"Kami-v2-MatteGray-Premium-HD\")",
        "hl.env(\"HYPRCURSOR_THEME\", \"Kami-v2-MatteGray-Premium-HD\")",
        "hl.exec_cmd(\"hyprctl setcursor Kami-v2-MatteGray-Premium-HD 24\")",
        "hl.env(\"SAL_USE_VCLPLUGIN\", \"gtk3\")",
        "hl.env(\"QT_QPA_PLATFORMTHEME\", \"qt5ct\")",
    };

    static const char *const look_and_feel[] = {
        "hl.config({ general = { gaps_in = 6, gaps_out = 12, border_size = 2, col = { active_border = { colors = {\"rgba(9c7a63ee)\", \"rgba(b3927bee)\", \"rgba(6f5241ee)\"}, angle = 45 }, inactive_border = \"rgba(3a2c25aa)\" }, resize_on_border = false, allow_tearing = false, layout = \"dwindle\" } })",
        "hl.config({ decoration = { rounding = 10, rounding_power = 2, active_opacity = 1.0, inactive_opacity = 1.0, shadow = { enabled = true, range = 12, render_power = 3, color = 0xee16110e }, blur = { enabled = true, size = 6, passes = 2, vibrancy = 0.18 } } })",
        "hl.config({ animations = { enabled = true }, dwindle = { preserve_split = true }, master = { new_status = \"master\" }, scrolling = {}, misc = { force_default_wallpaper = -1, disable_hyprland_logo = false, allow_session_lock_restore = true }, layers = {} })",
        "hl.config({ input = { kb_layout = \"us\", kb_variant = \"\", kb_model = \"\", kb_options = \"\", kb_rules = \"\", follow_mouse = 1, sensitivity = 0, touchpad = { natural_scroll = false } } })",
        "hl.gesture({ fingers = 3, direction = \"horizontal\", action = \"workspace\" })",
        "hl.device({ name = \"epic-mouse-v1\", sensitivity = -0.5 })",
    };

    static const char *const animations[] = {
        "hl.curve(\"easeOutQuint\", { type = \"bezier\", points = { {0.23, 1}, {0.32, 1} } })",
        "hl.curve(\"easeInOutCubic\", { type = \"bezier\", points = { {0.65, 0.05}, {0.36, 1} } })",
        "hl.curve(\"linear\", { type = \"bezier\", points = { {0, 0}, {1, 1} } })",
        "hl.curve(\"almostLinear\", { type = \"bezier\", points = { {0.5, 0.5}, {0.75, 1} } })",
        "hl.curve(\"quick\", { type = \"bezier\", points = { {0.15, 0}, {0.1, 1} } })",
        "hl.curve(\"easy\", { type = \"spring\", mass = 1, stiffness = 238.1191, damping = 24.21279333 })",
        "hl.animation({ leaf = \"global\", enabled = true, speed = 10, bezier = \"default\" })",
        "hl.animation({ leaf = \"border\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"windows\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"windowsIn\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\", style = \"popin 90%\" })",
        "hl.animation({ leaf = \"windowsOut\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\", style = \"popin 90%\" })",
        "hl.animation({ leaf = \"windowsMove\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"fadeIn\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"fadeOut\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"fade\", enabled = true, speed = 3.2, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"layers\", enabled = true, speed = 3.81, bezier = \"easeOutQuint\" })",
        "hl.animation({ leaf = \"layersIn\", enabled = true, speed = 4, bezier = \"easeOutQuint\", style = \"fade\" })",
        "hl.animation({ leaf = \"layersOut\", enabled = true, speed = 1.5, bezier = \"linear\", style = \"fade\" })",
        "hl.animation({ leaf = \"fadeLayersIn\", enabled = true, speed = 1.79, bezier = \"almostLinear\" })",
        "hl.animation({ leaf = \"fadeLayersOut\", enabled = true, speed = 1.39, bezier = \"almostLinear\" })",
        "hl.animation({ leaf = \"workspaces\", enabled = true, speed = 1.94, bezier = \"almostLinear\", style = \"fade\" })",
        "hl.animation({ leaf = \"workspacesIn\", enabled = true, speed = 1.21, bezier = \"almostLinear\", style = \"fade\" })",
        "hl.animation({ leaf = \"workspacesOut\", enabled = true, speed = 1.94, bezier = \"almostLinear\", style = \"fade\" })",
        "hl.animation({ leaf = \"zoomFactor\", enabled = true, speed = 7, bezier = \"quick\" })",
    };

    static const char *const static_binds[] = {
        "hl.bind(\"SUPER + Q\", hl.dsp.window.close())",
        "hl.bind(\"SUPER + L\", hl.dsp.exec_cmd(\"hyprlock\"))",
        "hl.bind(\"SUPER + E\", hl.dsp.exec_cmd(\"nemo\"))",
        "hl.bind(\"SUPER + V\", hl.dsp.window.float({ action = \"toggle\" }))",
        "hl.bind(\"SUPER + D\", hl.dsp.exec_cmd(\"pkill -x wofi || env QT_QPA_PLATFORMTHEME=qt5ct SAL_USE_VCLPLUGIN=gtk3 wofi --show drun\"))",
        "hl.bind(\"SUPER + P\", hl.dsp.window.pseudo())",
        "hl.bind(\"SUPER + J\", hl.dsp.layout(\"togglesplit\"))",
        "hl.bind(\"SUPER + left\", hl.dsp.focus({ direction = \"left\" }))",
        "hl.bind(\"SUPER + right\", hl.dsp.focus({ direction = \"right\" }))",
        "hl.bind(\"SUPER + up\", hl.dsp.focus({ direction = \"up\" }))",
        "hl.bind(\"SUPER + down\", hl.dsp.focus({ direction = \"down\" }))",
        "hl.bind(\"SUPER + S\", hl.dsp.workspace.toggle_special(\"magic\"))",
        "hl.bind(\"SUPER + SHIFT + S\", hl.dsp.window.move({ workspace = \"special:magic\" }))",
        "hl.bind(\"SUPER + mouse_down\", hl.dsp.focus({ workspace = \"e+1\" }))",
        "hl.bind(\"SUPER + mouse_up\", hl.dsp.focus({ workspace = \"e-1\" }))",
        "hl.bind(\"SUPER + mouse:272\", hl.dsp.window.drag(), { mouse = true })",
        "hl.bind(\"SUPER + mouse:273\", hl.dsp.window.resize(), { mouse = true })",
        "hl.bind(\"XF86AudioRaiseVolume\", hl.dsp.exec_cmd(\"wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+\"), { locked = true, repeating = true })",
        "hl.bind(\"XF86AudioLowerVolume\", hl.dsp.exec_cmd(\"wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-\"), { locked = true, repeating = true })",
        "hl.bind(\"XF86AudioMute\", hl.dsp.exec_cmd(\"wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle\"), { locked = true, repeating = true })",
        "hl.bind(\"XF86AudioMicMute\", hl.dsp.exec_cmd(\"wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle\"), { locked = true, repeating = true })",
        "hl.bind(\"XF86MonBrightnessUp\", hl.dsp.exec_cmd(\"brightnessctl -e4 -n2 set 5%+\"), { locked = true, repeating = true })",
        "hl.bind(\"XF86MonBrightnessDown\", hl.dsp.exec_cmd(\"brightnessctl -e4 -n2 set 5%-\"), { locked = true, repeating = true })",
        "hl.bind(\"XF86AudioNext\", hl.dsp.exec_cmd(\"playerctl next\"), { locked = true })",
        "hl.bind(\"XF86AudioPause\", hl.dsp.exec_cmd(\"playerctl play-pause\"), { locked = true })",
        "hl.bind(\"XF86AudioPlay\", hl.dsp.exec_cmd(\"playerctl play-pause\"), { locked = true })",
        "hl.bind(\"XF86AudioPrev\", hl.dsp.exec_cmd(\"playerctl previous\"), { locked = true })",
        "hl.bind(\"SUPER + R\", hl.dsp.exec_cmd(\"gtk-launch rstudio\"))",
        "hl.bind(\"Print\", hl.dsp.exec_cmd('grim -g \"$(slurp)\" - | swappy -f -'))",
        "hl.bind(\"SUPER + SHIFT + P\", hl.dsp.exec_cmd('grim -g \"$(slurp)\" - | swappy -f -'))",
        "hl.bind(\"SHIFT + Print\", hl.dsp.exec_cmd('grim ~/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png'))",
        "hl.bind(\"SUPER + SHIFT + M\", hl.dsp.exec_cmd(\"kitty -e rmpc\"))",
        "hl.bind(\"SUPER + Y\", hl.dsp.exec_cmd(\"ytm-rs\"))",
        "hl.bind(\"SUPER + F\", function() hl.dispatch(\"fullscreen\", \"0\") end)",
    };

    static const char *const rules_and_autostart[] = {
        "hl.window_rule({ name = \"suppress-maximize-events\", match = { class = \".*\" }, suppress_event = \"maximize\" })",
        "hl.window_rule({ name = \"fix-xwayland-drags\", match = { class = \"^$\", title = \"^$\", xwayland = true, float = true, pin = false }, no_focus = true })",
        "hl.window_rule({ name = \"move-hyprland-run\", match = { class = \"hyprland-run\" }, move = \"20 monitor_h-120\", float = true })",
        "hl.window_rule({ name = \"translucent-nemo\", match = { class = \"nemo\" }, opacity = \"0.90 0.80\" })",
        "hl.window_rule({ name = \"translucent-librewolf\", match = { class = \"^([Ll]ibre[Ww]olf)$\" }, opacity = \"0.78 0.70\" })",
        "hl.window_rule({ name = \"translucent-vlc\", match = { class = \"vlc\" }, opacity = \"1.0 0.88\" })",
        "hl.window_rule({ name = \"arch-screensaver\", match = { class = \"^(arch-screensaver)$\" }, fullscreen = true, border_size = 0, no_shadow = true, no_anim = true, opaque = true })",
        "hl.window_rule({ name = \"inhibit-idle-fullscreen\", match = { class = \"^([Ll]ibre[Ww]olf|firefox|mpv|vlc)$\" }, idle_inhibit = \"fullscreen\" })",
        "for _, ns in ipairs({ \"waybar\", \"wofi\", \"notifications\", \"gtk-layer-shell\" }) do hl.layer_rule({ name = \"blur-\" .. ns, match = { namespace = \"^(\" .. ns .. \")$\" }, blur = true }) end",
        "hl.on(\"hyprland.start\", function() hl.exec_cmd(\"waybar\") hl.exec_cmd(\"mako\") hl.exec_cmd(\"hyprpaper\") hl.exec_cmd(\"hypridle\") hl.exec_cmd(\"$HOME/.local/bin/bragi\") hl.exec_cmd(\"kitty\") end)",
    };

    if (send_list(sock_path, "env-monitors", env_and_monitors, ARRAY_LEN(env_and_monitors)) < 0 ||
        send_list(sock_path, "look-and-feel", look_and_feel, ARRAY_LEN(look_and_feel)) < 0 ||
        send_list(sock_path, "animations", animations, ARRAY_LEN(animations)) < 0 ||
        send_list(sock_path, "binds", static_binds, ARRAY_LEN(static_binds)) < 0 ||
        send_list(sock_path, "rules-autostart", rules_and_autostart, ARRAY_LEN(rules_and_autostart)) < 0) {
        return EXIT_FAILURE;
    }

    char ws_bind[128];
    for (int i = 1; i <= 10; i++) {
        int key = i % 10;
        snprintf(ws_bind, sizeof(ws_bind), "hl.bind(\"SUPER + %d\", hl.dsp.focus({ workspace = %d }))", key, i);
        if (send_eval(sock_path, "ws-focus", ws_bind) < 0) {
            return EXIT_FAILURE;
        }
        snprintf(ws_bind, sizeof(ws_bind), "hl.bind(\"SUPER + SHIFT + %d\", hl.dsp.window.move({ workspace = %d }))", key, i);
        if (send_eval(sock_path, "ws-move", ws_bind) < 0) {
            return EXIT_FAILURE;
        }
    }

    return EXIT_SUCCESS;
}
