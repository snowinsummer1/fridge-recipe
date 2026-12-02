#!/bin/sh
# macOS: 더블클릭 (처음 한 번은 터미널에서 chmod +x run.command 가 필요할 수 있음) / Linux: ./run.command
cd "$(dirname "$0")" || exit 1

if [ ! -f serve.py ]; then
  echo "serve.py was not found next to run.command. If you downloaded a ZIP, extract it first and run from the extracted folder."
  exit 1
fi

if command -v python3 >/dev/null 2>&1; then PY=python3
elif command -v python >/dev/null 2>&1; then PY=python
else
  echo "Python is not installed. Install it from https://www.python.org/downloads/"
  exit 1
fi

exec "$PY" serve.py
