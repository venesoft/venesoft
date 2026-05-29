# Issues de seguridad — seguimiento post-importación

Prioridad tras importar el código real del POS. Ejecutar `./scripts/security-scan.sh` y marcar aquí.

## Crítico (antes de producción)

| ID | Tarea | Estado |
|----|--------|--------|
| S1 | Mover contraseñas BD y JWT a variables de entorno | Pendiente |
| S2 | Eliminar credenciales en texto plano del historial Git si existieron | Pendiente |
| S3 | Hash de contraseñas de usuarios (no almacenamiento plano) | Pendiente |

## Alto

| ID | Tarea | Estado |
|----|--------|--------|
| S4 | `[Authorize]` o equivalente en todos los endpoints sensibles | Pendiente |
| S5 | Validar rol en servidor para anulaciones y descuentos | Pendiente |
| S6 | Consultas SQL parametrizadas (sin concatenar input) | Pendiente |

## Medio

| ID | Tarea | Estado |
|----|--------|--------|
| S7 | HTTPS y cookies Secure en producción | Pendiente |
| S8 | Rate limiting en login | Pendiente |
| S9 | Tabla o log de auditoría (anulación, cierre caja) | Pendiente |

## Cómo cerrar un ítem

1. Implementar en rama `feature/security-Sn`.
2. Pull Request a `main`.
3. Cambiar Estado a **Hecho** en este archivo.
