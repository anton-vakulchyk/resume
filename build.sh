#!/usr/bin/env bash
# Regenerate resume PDFs from their HTML sources (dark terminal + clean standalone).
# Usage:  ./build.sh            # render all resume HTML files to PDF
#         ./build.sh foo.html   # render a single file to foo.pdf
set -euo pipefail
cd "$(dirname "$0")"

CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[ ! -f "$CHROME" ] && CHROME="/Applications/Chromium.app/Contents/MacOS/Chromium"
[ ! -f "$CHROME" ] && CHROME="/Applications/Microsoft Edge.app/Contents/MacOS/Microsoft Edge"
[ ! -f "$CHROME" ] && CHROME="/Applications/Brave Browser.app/Contents/MacOS/Brave Browser"
if [ ! -f "$CHROME" ]; then
  echo "Error: no Chromium-based browser found (Chrome/Chromium/Edge/Brave)." >&2
  exit 1
fi

render () {
  local html="$1"
  local pdf="${html%.html}.pdf"
  "$CHROME" --headless --disable-gpu --no-pdf-header-footer \
    --user-data-dir="$(mktemp -d)" \
    --print-to-pdf="$pdf" "file://$PWD/$html" 2>/dev/null
  printf '  %-45s -> %-45s (%s)\n' "$html" "$pdf" "$(du -h "$pdf" | cut -f1)"
}

if [ "$#" -ge 1 ]; then
  render "$1"
else
  echo "Rendering resume PDFs..."
  render "anton-vakulchyk-resume-terminal.html"
  render "anton-vakulchyk-resume-standalone.html"
fi
echo "Done."
