# Windows wrapper (uv). En $PROFILE de PowerShell:
#   function pdf2md { uv run --script <carpeta del repo>\convert.py @args }
uv run --script "$PSScriptRoot\convert.py" @args
