#!/usr/bin/env bash
set -euo pipefail

# Mars Linux x86_64 Installer (universal: Ubuntu, Debian, Fedora, Arch, etc.)
# Usage:
#   curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash
#   MARS_NO_CLI=1 curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash
#   curl -fsSL https://lszxpro.github.io/Get-Mars/install.sh | bash -s -- --uninstall

REPO="lszxpro/Get-Mars"
VERSION="${MARS_VERSION:-latest}"
NO_CLI="${MARS_NO_CLI:-0}"
DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
INSTALL_DIR="${MARS_INSTALL_DIR:-$DATA_HOME/mars-app}"
BIN_DIR="${MARS_BIN_DIR:-$HOME/.local/bin}"
APPS_DIR="$DATA_HOME/applications"
ICON_DIR="$DATA_HOME/icons/hicolor/256x256/apps"
ARCHIVE="Mars-linux-x86_64.tar.gz"

log()  { printf '\033[1;38;5;209m[mars]\033[0m %s\n' "$*"; }
err()  { printf '\033[1;31m[mars]\033[0m %s\n' "$*" >&2; exit 1; }

if [ "${1:-}" = "--uninstall" ]; then
  log "Removing Mars binaries and desktop entry (sessions and API keys are kept)..."
  rm -rf "$INSTALL_DIR"
  rm -f "$BIN_DIR/mars" "$APPS_DIR/mars.desktop" "$ICON_DIR/mars.png"
  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
  fi
  log "Mars uninstalled."
  exit 0
fi

[ "$(uname -s)" = "Linux" ] || err "This installer is for Linux only (detected: $(uname -s))."
ARCH="$(uname -m)"
[ "$ARCH" = "x86_64" ] || err "Unsupported architecture: $ARCH (Mars Linux currently supports x86_64)."

if [ "$VERSION" = "latest" ]; then
  BASE_URL="https://github.com/$REPO/releases/latest/download"
else
  BASE_URL="https://github.com/$REPO/releases/download/$VERSION"
fi

download() {
  local url="$1" dest="$2"
  if command -v curl >/dev/null 2>&1; then
    curl -fL --progress-bar "$url" -o "$dest"
  elif command -v wget >/dev/null 2>&1; then
    wget -q --show-progress "$url" -O "$dest"
  else
    err "Neither curl nor wget is installed."
  fi
}

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

log "Downloading Mars ($VERSION) for Linux x86_64..."
download "$BASE_URL/$ARCHIVE" "$TMP/$ARCHIVE"

if command -v sha256sum >/dev/null 2>&1; then
  if download "$BASE_URL/SHA256SUMS.txt" "$TMP/SHA256SUMS.txt" 2>/dev/null; then
    EXPECTED="$(awk -v f="$ARCHIVE" '$2 == f { print $1 }' "$TMP/SHA256SUMS.txt")"
    if [ -n "$EXPECTED" ]; then
      ACTUAL="$(sha256sum "$TMP/$ARCHIVE" | awk '{ print $1 }')"
      [ "$EXPECTED" = "$ACTUAL" ] || err "SHA-256 mismatch! Expected $EXPECTED, got $ACTUAL."
      log "SHA-256 verified."
    fi
  fi
fi

log "Extracting to $INSTALL_DIR..."
tar -xzf "$TMP/$ARCHIVE" -C "$TMP"
[ -d "$TMP/Mars" ] || err "Unexpected archive layout."

mkdir -p "$(dirname "$INSTALL_DIR")" "$APPS_DIR" "$ICON_DIR"
rm -rf "$INSTALL_DIR"
mv "$TMP/Mars" "$INSTALL_DIR"

chmod +x "$INSTALL_DIR/mars-gui" "$INSTALL_DIR/.tools/opencode"
if [ "$NO_CLI" = "1" ]; then
  rm -rf "$INSTALL_DIR/bin" "$INSTALL_DIR/terminal" "$INSTALL_DIR/.tools/mars-terminal"
  rm -f "$BIN_DIR/mars"
else
  chmod +x "$INSTALL_DIR/bin/mars" "$INSTALL_DIR/.tools/mars-terminal"
  mkdir -p "$BIN_DIR"
  ln -sf "$INSTALL_DIR/bin/mars" "$BIN_DIR/mars"
fi

cp -f "$INSTALL_DIR/mars.png" "$ICON_DIR/mars.png"
cat > "$APPS_DIR/mars.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Mars
Comment=Independent BYOK AI coding client (Rust + Slint)
Exec=$INSTALL_DIR/mars-gui %f
Icon=mars
Terminal=false
Categories=Development;IDE;
StartupWMClass=mars
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
fi

log "Mars installed successfully!"
log "Launch GUI: $INSTALL_DIR/mars-gui (or open 'Mars' from your app menu)"
if [ "$NO_CLI" != "1" ]; then
  log "CLI linked at: $BIN_DIR/mars"
  case ":$PATH:" in
    *":$BIN_DIR:"*) ;;
    *) log "Note: add $BIN_DIR to your PATH to run 'mars' directly (e.g. export PATH=\"\$HOME/.local/bin:\$PATH\")." ;;
  esac
fi
