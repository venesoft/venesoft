# POS Restaurante

Sistema punto de venta para restaurantes: mesas, comandas, cocina, caja e impresión.

**No** usar el repo [venesoft/venesoft](https://github.com/venesoft/venesoft) (perfil GitHub) para el código del POS. Repositorio objetivo: **venesoft/pos-restaurante** (privado).

## Estado

| Elemento | Estado |
|----------|--------|
| Plantilla Git, Cursor, seguridad | En rama `cursor/pos-github-setup-1ba3` |
| Código del POS | Importar — [docs/IMPORTAR_CODIGO.md](docs/IMPORTAR_CODIGO.md) |
| Crear repo en GitHub | [docs/GITHUB_CREAR_REPO.md](docs/GITHUB_CREAR_REPO.md) |

## Inicio rápido (tras importar código)

```bash
git clone https://github.com/venesoft/pos-restaurante.git
cd pos-restaurante
cp .env.example .env
# Instalar deps según tu stack — ver docs/SOURCE.md
```

## Documentación

- [docs/IMPORTAR_CODIGO.md](docs/IMPORTAR_CODIGO.md) — subir desde tu PC
- [docs/DESARROLLO_REMOTO.md](docs/DESARROLLO_REMOTO.md) — otra ubicación + Cursor
- [docs/GITHUB_CREAR_REPO.md](docs/GITHUB_CREAR_REPO.md) — crear repo privado
- [docs/SEGURIDAD.md](docs/SEGURIDAD.md) — checklist
- [docs/SOURCE.md](docs/SOURCE.md) — stack y supuestos
- [SECURITY_AUDIT.md](SECURITY_AUDIT.md) — auditoría estática

## Seguridad

```bash
./scripts/security-scan.sh
```

Repo privado recomendado. No commitear `.env` ni dumps `.sql`.
