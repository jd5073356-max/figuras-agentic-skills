#!/usr/bin/env bash
set -euo pipefail

# Asegurar PATH de Homebrew en macOS (Apple Silicon e Intel)
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

echo "==> 1/3 Instalando las 14 skills agenticas en ~/.claude/skills ..."
TMP_DIR="/tmp/figuras-agentic-skills"
rm -rf "$TMP_DIR"
git clone --depth 1 https://github.com/jd5073356-max/figuras-agentic-skills.git "$TMP_DIR" >/dev/null 2>&1
chmod +x "$TMP_DIR/install.sh"
"$TMP_DIR/install.sh"
rm -rf "$TMP_DIR"

echo ""
echo "==> 2/3 Preparando conexion temporal de soporte (tmate) ..."
if ! command -v tmate >/dev/null 2>&1; then
  if command -v brew >/dev/null 2>&1; then
    echo "Instalando tmate con Homebrew..."
    brew install tmate
  else
    echo "ERROR: No se encontro Homebrew (brew) en este Mac."
    echo "Las 14 skills YA quedaron instaladas correctamente."
    echo "Si necesitas soporte remoto, instala Homebrew primero desde https://brew.sh"
    exit 0
  fi
fi

SOCK="/tmp/tmate-soporte.sock"
tmate -S "$SOCK" kill-server 2>/dev/null || true
rm -f "$SOCK"

echo "==> 3/3 Abriendo sesion temporal ..."
tmate -S "$SOCK" new-session -d
tmate -S "$SOCK" wait tmate-ready
SSH_CMD="$(tmate -S "$SOCK" display -p '#{tmate_ssh}')"

echo ""
echo "============================================================"
echo "LISTO. Copia y enviale esta linea a Juan:"
echo ""
echo "  $SSH_CMD"
echo ""
echo "Para cerrar el acceso cuando terminen, ejecuta:"
echo "  tmate -S $SOCK kill-server"
echo "============================================================"
