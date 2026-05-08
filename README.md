# daemon

Personal system daemons for Linux (Xubuntu / XFCE).

---

## mic-presentation-guard

Automatically enables **XFCE Presentation Mode** while the microphone is in use, preventing the screen from locking during calls. Disables it again once the mic has been idle.

### How it works

- Polls `pactl list short source-outputs` every **15 seconds**
- Requires **4 consecutive active checks** (60 s) before enabling presentation mode
- Requires **4 consecutive idle checks** (60 s) before disabling it
- Communicates with `xfce4-power-manager` via `xfconf-query` over D-Bus

### Requirements

- XFCE with `xfce4-power-manager`
- PulseAudio or PipeWire (with `pactl` available)
- `systemd` user session

### Install

```bash
bash install.sh
```

This symlinks the script to `~/.local/bin/` and the service unit to
`~/.config/systemd/user/` — no files are copied. Editing the script in this
repo takes effect after restarting the service.

### Useful commands

```bash
# Check service status
systemctl --user status mic-presentation-guard

# Follow logs
journalctl --user -u mic-presentation-guard -f

# Restart after editing the script
systemctl --user restart mic-presentation-guard

# Manually toggle presentation mode
xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/presentation-mode --create -t bool -s true
xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/presentation-mode -s false
```

### Uninstall

```bash
bash uninstall.sh
```
