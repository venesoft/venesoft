#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
REPORT="$ROOT/SECURITY_AUDIT.md"
DATE="$(date -u +"%Y-%m-%d %H:%M UTC")"
findings=0

{
  echo "# Informe de auditoría de seguridad (estático)"
  echo ""
  echo "Generado: **$DATE**"
  echo ""
} > "$REPORT"

echo "## 1. Posibles secretos" >> "$REPORT"
echo '```' >> "$REPORT"
if command -v rg >/dev/null 2>&1; then
  if rg -i -n --glob '!.git' --glob '!node_modules' --glob '!bin' --glob '!obj' --glob '!*.md' \
    -e 'password\s*=\s*["'"'"'][^"'"'"']+' \
    -e 'api[_-]?key\s*=\s*["'"'"']' \
    "$ROOT" 2>/dev/null | head -50; then
    findings=$((findings + 1))
  else
    echo "(sin coincidencias obvias)"
  fi
else
  echo "(rg no instalado)"
fi
echo '```' >> "$REPORT"

echo "" >> "$REPORT"
echo "## 2. Archivos .env" >> "$REPORT"
if find "$ROOT" -name '.env' -not -path '*/.git/*' 2>/dev/null | grep -q .; then
  find "$ROOT" -name '.env' -not -path '*/.git/*' >> "$REPORT"
  findings=$((findings + 1))
else
  echo "Ningun archivo .env en el arbol (correcto)." >> "$REPORT"
fi

echo "" >> "$REPORT"
echo "## 3. Auth en codigo" >> "$REPORT"
echo '```' >> "$REPORT"
if command -v rg >/dev/null 2>&1; then
  rg -n --glob '!.git' -e 'Authorize|UseAuthentication|jwt|passport' "$ROOT" 2>/dev/null | head -25 >> "$REPORT" || echo "(pendiente: importar backend)" >> "$REPORT"
fi
echo '```' >> "$REPORT"

echo "" >> "$REPORT"
echo "## 4. Checklist: docs/SEGURIDAD.md" >> "$REPORT"
echo "" >> "$REPORT"
echo "**Categorias con alertas:** $findings" >> "$REPORT"
echo "Re-ejecutar tras importar el codigo del POS." >> "$REPORT"

echo "Informe: $REPORT"
