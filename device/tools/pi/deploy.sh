#!/usr/bin/env bash
set -euo pipefail

# Deploys the program, and config/ if there is one, to ~/apps/<APP> on the Pi over SSH.
#
# Usage:
#   tools/pi/deploy.sh                    # deploy DEFAULT_BIN
#   tools/pi/deploy.sh <path to binary>   # or another build

# ── Your program: set these to match your CMake project ──
# The executable's name, from add_executable() in CMakeLists.txt (set the same in run.sh).
APP="device"
# Your build of it for the Pi (arm64): the dev container's own build does not run there.
DEFAULT_BIN="build/pi-debug/${APP}"

: "${PI_USER:?PI_USER not set — copy .env.sample to .env and configure it.}"
: "${PI_HOST:?PI_HOST not set — copy .env.sample to .env and configure it.}"

PORT="${PI_PORT:-22}"
PI="${PI_USER}@${PI_HOST}"
REMOTE_DIR="/home/${PI_USER}/apps/${APP}"
LOCAL_BIN="${1:-${DEFAULT_BIN}}"

if [[ ! -f "${LOCAL_BIN}" ]]; then
  echo "Binary not found: ${LOCAL_BIN}" >&2
  exit 2
fi
if ! file "${LOCAL_BIN}" | grep -q aarch64; then
  echo "Not an arm64 binary: ${LOCAL_BIN} — build it for the Pi first." >&2
  exit 2
fi

SSH_OPTS=(-p "${PORT}" -o StrictHostKeyChecking=accept-new)
RSYNC_RSH="ssh -p ${PORT} -o StrictHostKeyChecking=accept-new"

echo "==> Deploying ${LOCAL_BIN} -> ${PI}:${REMOTE_DIR}/${APP}"
ssh "${SSH_OPTS[@]}" "${PI}" "mkdir -p '${REMOTE_DIR}'"
rsync -av -e "${RSYNC_RSH}" "${LOCAL_BIN}" "${PI}:${REMOTE_DIR}/${APP}"
if [[ -d config ]]; then
  rsync -av -e "${RSYNC_RSH}" config/ "${PI}:${REMOTE_DIR}/config/"
fi
ssh "${SSH_OPTS[@]}" "${PI}" "chmod +x '${REMOTE_DIR}/${APP}'"

echo "==> Deploy complete."
