#!/usr/bin/env bash
set -euo pipefail

# Runs the deployed program on the Pi over SSH; arguments are passed to it.
#
# Usage:
#   tools/pi/run.sh
#   tools/pi/run.sh <arguments for the program>

# ── Your program: the same name as in deploy.sh ──
APP="device"

: "${PI_USER:?PI_USER not set — copy .env.sample to .env and configure it.}"
: "${PI_HOST:?PI_HOST not set — copy .env.sample to .env and configure it.}"

PORT="${PI_PORT:-22}"
PI="${PI_USER}@${PI_HOST}"
REMOTE_DIR="/home/${PI_USER}/apps/${APP}"

SSH_OPTS=(-p "${PORT}" -o StrictHostKeyChecking=accept-new)

echo "==> Running ${REMOTE_DIR}/${APP} on ${PI}..."
# -t gives the remote command a terminal, so Ctrl+C here reaches the program on
# the Pi as SIGINT. Without it, Ctrl+C only ends the local ssh and it keeps running.
exec ssh -t "${SSH_OPTS[@]}" "${PI}" "${REMOTE_DIR}/${APP}" "$@"
