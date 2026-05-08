#!/bin/bash
set -euo pipefail

SERVICE="mic-presentation-guard.service"
SCRIPT="mic-presentation-guard"

systemctl --user disable --now "$SERVICE" 2>/dev/null || true

rm -f "$HOME/.local/bin/$SCRIPT"
rm -f "$HOME/.config/systemd/user/$SERVICE"

systemctl --user daemon-reload

echo "Uninstalled."
