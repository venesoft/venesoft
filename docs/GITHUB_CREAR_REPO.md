# Crear pos-restaurante en GitHub

El token del agente en la nube **no puede** crear repos en `venesoft`. Créalo manualmente:

1. [github.com/new](https://github.com/new)
2. Nombre: `pos-restaurante`, **Private**
3. Sin README si subes desde tu PC

## Subir esta plantilla

Desde la rama `cursor/pos-github-setup-1ba3`:

```bash
./scripts/push-to-pos-repo.sh
```

O manualmente:

```bash
git remote add pos https://github.com/venesoft/pos-restaurante.git
git push -u pos cursor/pos-github-setup-1ba3:main
```

O ver [IMPORTAR_CODIGO.md](./IMPORTAR_CODIGO.md) para subir tu código directamente.

## Bootstrap desde rama en venesoft/venesoft

```bash
git clone -b cursor/pos-github-setup-1ba3 https://github.com/venesoft/venesoft.git pos-bootstrap
cd pos-bootstrap
./scripts/push-to-pos-repo.sh
```
