#!/usr/bin/env bash
# Set up the tools that build Caracas 2010 on a fresh machine or in a cloud session (Linux or macOS):
#   - Typst 0.15.1 (the book is pinned to it), into ~/.local/bin unless the right version is on the PATH;
#   - the Python modules in requirements.txt, into .venv (tools/build.py finds it);
#   - ImageMagick 7 (`magick`), needed only for the photos: it tries the system's package manager, and with only
#     ImageMagick 6 it puts a small `magick` wrapper in ~/.local/bin.
# Nothing else here needs the kit or the Spanish Core: without them tools/build.py makes the proof
# (dist/Caracas_2010_ES-prueba.pdf), which breaks every page as the real book does.
#
#     tools/setup.sh && .venv/bin/python tools/build.py
set -euo pipefail
cd "$(dirname "$0")/.."
TYPST_VERSION=0.15.1
BIN="$HOME/.local/bin"
mkdir -p "$BIN"
ORIGINAL_PATH="$PATH"
export PATH="$BIN:$PATH"

# Typst
if [ "$(typst --version 2>/dev/null | awk '{print $2}')" != "$TYPST_VERSION" ]; then
  case "$(uname -s)-$(uname -m)" in
    Linux-x86_64) target=x86_64-unknown-linux-musl ;;
    Linux-aarch64 | Linux-arm64) target=aarch64-unknown-linux-musl ;;
    Darwin-x86_64) target=x86_64-apple-darwin ;;
    Darwin-arm64) target=aarch64-apple-darwin ;;
    *) echo "No Typst build for $(uname -s) $(uname -m): install Typst $TYPST_VERSION by hand" >&2; exit 1 ;;
  esac
  tmp=$(mktemp -d)
  curl -fsSL "https://github.com/typst/typst/releases/download/v$TYPST_VERSION/typst-$target.tar.xz" | tar -xJ -C "$tmp"
  install -m 755 "$tmp/typst-$target/typst" "$BIN/typst"
  rm -rf "$tmp"
fi
echo "typst: $(command -v typst) ($(typst --version))"

# Python modules
if [ ! -x .venv/bin/python ]; then
  python3 -m venv .venv
fi
.venv/bin/python -m pip install --quiet --upgrade pip
.venv/bin/python -m pip install --quiet -r requirements.txt
echo "python: .venv ($(.venv/bin/python --version))"

# ImageMagick 7, for the photos
if ! command -v magick >/dev/null; then
  sudo=""
  [ "$(id -u)" = 0 ] || sudo="sudo -n"
  if command -v apt-get >/dev/null; then
    $sudo apt-get install -y -qq imagemagick >/dev/null 2>&1 || true
  elif command -v dnf >/dev/null; then
    $sudo dnf install -y -q ImageMagick >/dev/null 2>&1 || true
  elif command -v brew >/dev/null; then
    brew install imagemagick >/dev/null || true
  fi
fi
if ! command -v magick >/dev/null && command -v convert >/dev/null; then
  # ImageMagick 6 (Debian, Ubuntu): `magick identify …` is `identify …`, any other `magick …` is `convert …`
  cat > "$BIN/magick" <<'EOF'
#!/bin/sh
if [ "$1" = identify ]; then shift; exec identify "$@"; fi
exec convert "$@"
EOF
  chmod 755 "$BIN/magick"
fi
if command -v magick >/dev/null; then
  echo "magick: $(command -v magick)"
else
  echo "AVISO: no ImageMagick: the photos will be grey boxes (the pages break the same)" >&2
fi

# The community kit (never in git: Onyx Path's): unpacked from Onyx Path's three files when they are at hand, by
# default in the folder above the checkout (KIT_ZIPS=… to look elsewhere); see README, «Setup».
KIT_ZIPS="${KIT_ZIPS:-..}"
if [ ! -d kit ] && [ -f "$KIT_ZIPS/Curseborne_CommunityContent_Interior.pdf" ] \
    && [ -f "$KIT_ZIPS/Curseborne_CommunityContent_LayoutTemplates.zip" ] \
    && [ -f "$KIT_ZIPS/Curseborne_Community_Content_Art_Pack_1.zip" ]; then
  tmp=$(mktemp -d)
  unzip -q "$KIT_ZIPS/Curseborne_CommunityContent_LayoutTemplates.zip" -d "$tmp/lt"
  unzip -q "$KIT_ZIPS/Curseborne_Community_Content_Art_Pack_1.zip" -d "$tmp/ap"
  mkdir -p kit/layout-templates
  mv "$tmp/lt/Curseborne_CommunityContent_Interior Folder" kit/layout-templates/interior
  mv "$tmp/lt/Curseborne_CommunityContent_Cover Folder" kit/layout-templates/cover
  mv "$tmp/ap/ArtPack" kit/art-pack-1
  cp "$KIT_ZIPS/Curseborne_CommunityContent_Interior.pdf" kit/
  rm -rf "$tmp"
  echo "kit: unpacked from $KIT_ZIPS"
fi
[ -d kit ] || echo "No kit/: tools/build.py will make the proof, dist/Caracas_2010_ES-prueba.pdf"
case ":$ORIGINAL_PATH:" in *":$BIN:"*) ;; *) echo "Add $BIN to your PATH for typst and magick" ;; esac
