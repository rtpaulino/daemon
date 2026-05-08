#!/bin/bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$HOME/.local/bin"
SYSTEMD_DIR="$HOME/.config/systemd/user"
SCRIPT="mic-presentation-guard"
SERVICE="mic-presentation-guard.service"

chmod +x "$REPO_DIR/$SCRIPT"

mkdir -p "$BIN_DIR"
ln -sf "$REPO_DIR/$SCRIPT" "$BIN_DIR/$SCRIPT"
echo "Linked: $BIN_DIR/$SCRIPT -> $REPO_DIR/$SCRIPT"

mkdir -p "$SYSTEMD_DIR"
ln -sf "$REPO_DIR/$SERVICE" "$SYSTEMD_DIR/$SERVICE"
echo "Linked: $SYSTEMD_DIR/$SERVICE -> $REPO_DIR/$SERVICE"

systemctl --user daemon-reload
systemctl --user enable --now "$SERVICE"

echo ""
echo "Done. Check status with:"
echo "  systemctl --user status $SERVICE"
echo "  journalctl --user -u $SERVICE -f"
