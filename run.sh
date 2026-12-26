#!/usr/bin/env bash
# Local, single-user development only. Never kill unrelated processes.
set -eu
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PIDS=()
cleanup() {
  if (( ${#PIDS[@]} )); then
    kill "${PIDS[@]}" 2>/dev/null || true
    wait "${PIDS[@]}" 2>/dev/null || true
  fi
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
PYTHON="${PYTHON:-python3}"
if [ -x "$ROOT/backend/venv/bin/python" ]; then
  PYTHON="$ROOT/backend/venv/bin/python"
fi
command -v "$PYTHON" >/dev/null || { echo "Install Python and backend dependencies first."; exit 1; }
command -v node >/dev/null || { echo "Install Node.js and npm first."; exit 1; }
[ -d "$ROOT/frontend/node_modules" ] || { echo "Run npm ci in frontend/ first."; exit 1; }
"$PYTHON" -c 'import fastapi, uvicorn, sqlalchemy, aiosqlite, PyPDF2' || { echo "Install backend requirements first."; exit 1; }
echo "Local-only sandbox. Do not use real student data. Optional Ollama must be started by you."
(
  cd "$ROOT/backend"
  exec "$PYTHON" -m uvicorn main:app --host 127.0.0.1 --port 8000
) & PIDS+=("$!")
(
  cd "$ROOT/frontend"
  exec node node_modules/vite/bin/vite.js --host 127.0.0.1 --port 5173 --strictPort
) & PIDS+=("$!")
echo "Starting http://127.0.0.1:5173 (frontend) and http://127.0.0.1:8000/health (backend)."
# Exit if either service stops; trap cleans up only this launcher's jobs.
while kill -0 "${PIDS[0]}" 2>/dev/null && kill -0 "${PIDS[1]}" 2>/dev/null; do sleep 1; done
echo "A service stopped; check the logs above." >&2
exit 1
