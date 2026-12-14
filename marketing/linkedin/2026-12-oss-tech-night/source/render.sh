#!/bin/sh
# Rendert alle LinkedIn-Motive aus index.html in den übergeordneten Ordner:
# je ein PNG und ein bearbeitbares SVG. Das Layout ist 1200 × 1200 px groß,
# die PNGs werden in doppelter Auflösung (2400 × 2400) gerendert, damit
# Schrift und Kanten scharf bleiben. Braucht nur Google Chrome (macOS-Pfad,
# per CHROME überschreibbar) und perl.
set -eu

CHROME="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
SRC="$(cd "$(dirname "$0")" && pwd)"
OUT="$(dirname "$SRC")"
PROFILE="$(mktemp -d)"
trap 'rm -rf "$PROFILE"' EXIT

chrome() {
  "$CHROME" --headless --disable-gpu --hide-scrollbars \
    --allow-file-access-from-files \
    --user-data-dir="$PROFILE" \
    --force-device-scale-factor=2 \
    --window-size=1200,1200 \
    --virtual-time-budget=8000 \
    "$@" 2>/dev/null
}

render() {
  url="file://$SRC/index.html?slide=$1"
  chrome --screenshot="$OUT/$2.png" "$url"
  chrome --dump-dom "$url&format=svg" |
    perl -0ne 'print $1 if m{<script type="text/plain" id="svg-out">(.*?)</script>}s' \
      >"$OUT/$2.svg"
  if [ ! -s "$OUT/$2.svg" ]; then
    echo "SVG-Export für $2 fehlgeschlagen" >&2
    exit 1
  fi
  echo "$2"
}

render event 01-event
render sebastian-bergmann 02-talk-sebastian-bergmann
render hendrik-ebbers 03-talk-hendrik-ebbers
render marc-ohm 04-talk-marc-ohm
render sebastian-kawelke 05-talk-sebastian-kawelke
render lineup 06-alle-talks
# 06-alle-talks-gleichmaessig (Variante: Fotos oben bündig mit dem Namen) ist
# von Hand in Illustrator bearbeitet und wird hier nicht mehr erzeugt, damit
# ein neuer Lauf die Bearbeitung nicht überschreibt. Die Fassung aus der
# Vorlage lässt sich bei Bedarf unter anderem Namen rendern:
# render lineup-top 06-alle-talks-gleichmaessig-vorlage
