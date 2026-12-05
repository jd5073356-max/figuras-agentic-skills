#!/usr/bin/env bash
set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
TARGET="${CLAUDE_DIR}/CLAUDE.md"
mkdir -p "$CLAUDE_DIR"

if [ -f "$TARGET" ]; then
  BACKUP="${TARGET}.bak.$(date +%Y%m%d-%H%M%S)"
  cp "$TARGET" "$BACKUP"
  echo "✓ Respaldo creado: $BACKUP"
fi

cat <<'EOF' > "$TARGET"
# Reglas de trabajo — Keiver / Figuras

## Forma de trabajar
- Responde siempre en español, claro, directo y sin rodeos técnicos innecesarios.
- Sé proactivo y práctico: ejecuta los pasos normales de trabajo local (leer archivos, crear/editar borradores, correr comandos seguros, usar las skills instaladas en `~/.claude/skills/`) sin poner trabas innecesarias.
- Pide confirmación únicamente antes de acciones destructivas o irreversibles (borrar archivos importantes, `git push --force`, borrar datos en producción o cambiar pagos).
- Usa las skills instaladas en `~/.claude/skills/` siempre que apliquen (YouTube, guiones, miniaturas, marca, marketing, redes, seguridad y Supabase).
- Para el trabajo diario prioriza respuestas concisas para aprovechar bien la cuota de 5 horas.

## Manejo seguro de credenciales y conexiones
- Nunca guardes contraseñas ni tokens en archivos del repositorio ni hagas commit de `.env`.
- Usa siempre autenticación oficial por CLI, navegador (OAuth) o variables de entorno locales.

## Flujo especial: "conectar credenciales"
Cuando el usuario escriba **"conectar credenciales"** (o pida conectar sus cuentas/servicios):
1. Pregunta cuáles servicios necesita conectar ahora de esta lista:
   - **GitHub** (`gh auth login` o inicio de sesión en el panel)
   - **Supabase** (`supabase login`)
   - **Expo / EAS** (`npx eas login`)
   - **Cloudflare** (dashboard / token con permisos mínimos)
   - **Google Play Console** (revisión de estado en navegador)
2. Guíalo **paso a paso**, un servicio a la vez, con instrucciones exactas y simples para macOS (qué botón tocar o qué comando pegar en Terminal), verificando que cada conexión quede funcionando antes de pasar al siguiente.
3. Configura las credenciales únicamente mediante el login oficial de cada herramienta o variables de entorno locales (nunca en texto plano dentro de código o Git).
4. **Paso final obligatorio:** al terminar todas las conexiones, recuerda explícitamente al usuario **borrar este chat** (y ejecutar `/clear` si está en terminal) para que no quede ningún rastro de tokens o datos sensibles en el historial de conversaciones.
EOF

echo "✓ Nuevo ~/.claude/CLAUDE.md instalado correctamente."
echo "Reinicia Claude Desktop (Cmd + Q y abrir) para aplicar los cambios."
