# Informe de auditoría de seguridad (estático)

Generado: **2026-05-23 02:31 UTC**

## 1. Posibles secretos
```
```

## 2. Archivos .env
Ningun archivo .env en el arbol (correcto).

## 3. Auth en codigo
```
/workspace/scripts/security-scan.sh:44:  rg -n --glob '!.git' -e 'Authorize|UseAuthentication|jwt|passport' "$ROOT" 2>/dev/null | head -25 >> "$REPORT" || echo "(pendiente: importar backend)" >> "$REPORT"
```

## 4. Checklist: docs/SEGURIDAD.md

**Categorias con alertas:** 0
Re-ejecutar tras importar el codigo del POS.
