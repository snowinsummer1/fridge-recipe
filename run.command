#!/bin/sh
# macOS: 더블클릭 (처음 한 번은 터미널에서 chmod +x run.command 가 필요할 수 있음) / Linux: ./run.command
cd "$(dirname "$0")" || exit 1

if command -v python3 >/dev/null 2>&1; then PY=python3
elif command -v python >/dev/null 2>&1; then PY=python
else
  echo "Python is not installed. Install it from https://www.python.org/downloads/"
  exit 1
fi

echo "Starting Fridge Recipe at http://localhost:8000  (Ctrl+C to stop)"
( sleep 2; (open http://localhost:8000/ || xdg-open http://localhost:8000/) >/dev/null 2>&1 ) &
exec "$PY" -m http.server 8000
