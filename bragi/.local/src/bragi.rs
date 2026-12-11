use std::env;
use std::io::{Read, Write};
use std::os::unix::net::UnixStream;
use std::process::{Command, Stdio};
use std::thread;
use std::time::Duration;

const DEFAULT_BTN_X: i32 = 1185;
const DEFAULT_MON_W: i32 = 1280;
const WINDOW_NAME: &str = "bragi";

fn config_dir() -> String {
    let home = env::var("HOME").unwrap_or_default();
    format!("{}/.config/bragi", home)
}

fn hypr_socket_path() -> Option<String> {
    let runtime_dir = env::var("XDG_RUNTIME_DIR").ok()?;
    let instance_sig = env::var("HYPRLAND_INSTANCE_SIGNATURE").ok()?;
    Some(format!("{}/hypr/{}/.socket.sock", runtime_dir, instance_sig))
}

fn read_cursor_socket(sock_path: &str) -> Option<String> {
    let mut stream = UnixStream::connect(sock_path).ok()?;
    let timeout = Some(Duration::from_millis(100));
    stream.set_read_timeout(timeout).ok()?;
    stream.set_write_timeout(timeout).ok()?;
    stream.write_all(b"cursorpos").ok()?;

    let mut buf = [0u8; 256];
    let n = stream.read(&mut buf).ok()?;
    if n == 0 {
        return None;
    }
    Some(String::from_utf8_lossy(&buf[..n]).trim().to_string())
}

fn read_cursor_cli() -> Option<String> {
    let out = Command::new("hyprctl")
        .arg("cursorpos")
        .stderr(Stdio::null())
        .output()
        .ok()?;
    if !out.status.success() {
        return None;
    }
    Some(String::from_utf8_lossy(&out.stdout).trim().to_string())
}

fn get_cursor(sock_path: Option<&str>) -> Option<(i32, i32)> {
    let raw = sock_path
        .and_then(read_cursor_socket)
        .or_else(read_cursor_cli)?;
    let (x_str, y_str) = raw.split_once(',')?;
    let x = x_str.trim().parse::<i32>().ok()?;
    let y = y_str.trim().parse::<i32>().ok()?;
    Some((x, y))
}

fn ping_daemon(cfg: &str) -> bool {
    Command::new("eww")
        .args(["--config", cfg, "ping"])
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .status()
        .map(|s| s.success())
        .unwrap_or(false)
}

fn ensure_daemon(cfg: &str) {
    if ping_daemon(cfg) {
        return;
    }
    let _ = Command::new("eww")
        .args(["--config", cfg, "daemon"])
        .stdin(Stdio::null())
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .spawn();

    for _ in 0..15 {
        thread::sleep(Duration::from_millis(100));
        if ping_daemon(cfg) {
            break;
        }
    }
}

fn is_popup_open(cfg: &str) -> bool {
    Command::new("eww")
        .args(["--config", cfg, "active-windows"])
        .stderr(Stdio::null())
        .output()
        .map(|out| String::from_utf8_lossy(&out.stdout).contains(WINDOW_NAME))
        .unwrap_or(false)
}

fn eww_cmd(cfg: &str, action: &str) {
    let _ = Command::new("eww")
        .args(["--config", cfg, action, WINDOW_NAME])
        .stdin(Stdio::null())
        .stdout(Stdio::null())
        .stderr(Stdio::null())
        .spawn();
}

fn parse_config() -> (i32, i32) {
    let args: Vec<String> = env::args().collect();
    let btn_x = args
        .get(1)
        .and_then(|s| s.parse::<i32>().ok())
        .or_else(|| env::var("HOVER_BTN_X").ok().and_then(|s| s.parse().ok()))
        .unwrap_or(DEFAULT_BTN_X);

    let mon_w = args
        .get(2)
        .and_then(|s| s.parse::<i32>().ok())
        .or_else(|| env::var("HOVER_MON_W").ok().and_then(|s| s.parse().ok()))
        .unwrap_or(DEFAULT_MON_W);

    (btn_x, mon_w)
}

fn main() {
    let cfg = config_dir();
    ensure_daemon(&cfg);

    match env::args().nth(1).as_deref() {
        Some("open") => {
            eww_cmd(&cfg, "open");
            return;
        }
        Some("close") => {
            eww_cmd(&cfg, "close");
            return;
        }
        Some("toggle") => {
            if is_popup_open(&cfg) {
                eww_cmd(&cfg, "close");
            } else {
                eww_cmd(&cfg, "open");
            }
            return;
        }
        _ => {}
    }

    let (btn_x, mon_w) = parse_config();
    let sock_path = hypr_socket_path();
    let mut popup_open = is_popup_open(&cfg);
    let mut leave_ticks: u8 = 0;

    loop {
        if let Some((x, y)) = get_cursor(sock_path.as_deref()) {
            let in_btn = (btn_x - 45..=btn_x + 45).contains(&x) && (0..=44).contains(&y);
            let in_popup_zone = (mon_w - 255..=mon_w).contains(&x) && (0..=78).contains(&y);

            if !popup_open {
                if in_btn {
                    eww_cmd(&cfg, "open");
                    popup_open = true;
                    leave_ticks = 0;
                }
            } else if in_btn || in_popup_zone {
                leave_ticks = 0;
            } else {
                leave_ticks += 1;
                if leave_ticks >= 6 {
                    if is_popup_open(&cfg) {
                        eww_cmd(&cfg, "close");
                    }
                    popup_open = false;
                    leave_ticks = 0;
                }
            }
        }

        thread::sleep(Duration::from_millis(35));
    }
}
