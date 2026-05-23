# Informe de auditoría de seguridad (estático)

Generado: **2026-05-23 02:36 UTC**

## 1. Posibles secretos
```
```

## 2. Archivos .env
Ningun archivo .env en el arbol (correcto).

## 3. Auth en codigo
```
/workspace/scripts/security-scan.sh:44:  rg -n --glob '!.git' -e 'Authorize|UseAuthentication|jwt|passport' "$ROOT" 2>/dev/null | head -25 >> "$REPORT" || echo "(pendiente: importar backend)" >> "$REPORT"
/workspace/docs/SECURITY_ISSUES.md:17:| S4 | `[Authorize]` o equivalente en todos los endpoints sensibles | Pendiente |
```

## 4. Checklist: docs/SEGURIDAD.md

**Categorias con alertas:** 0
Re-ejecutar tras importar el codigo del POS.
