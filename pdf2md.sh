#!/usr/bin/env bash
# Linux/macOS wrapper (uv). Instalar desde la carpeta del repo: ln -s "$PWD/pdf2md.sh" ~/bin/pdf2md
# uv lee las dependencias del encabezado de convert.py y las cachea pineadas.
set -euo pipefail
exec uv run --script "$(dirname "$(readlink -f "$0")")/convert.py" "$@"
