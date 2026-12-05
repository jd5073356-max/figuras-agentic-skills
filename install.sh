#!/usr/bin/env bash
set -euo pipefail

DEST="${HOME}/.claude/skills"
SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"

mkdir -p "$DEST"

count=0
for dir in "$SRC"/*; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  rm -rf "${DEST:?}/$name"
  cp -R "$dir" "$DEST/$name"
  echo "✓ Instalada: $name"
  count=$((count + 1))
done

echo ""
echo "Listo: $count skills instaladas en $DEST"
echo "Reinicia Claude Code para activarlas en todas tus cuentas."
