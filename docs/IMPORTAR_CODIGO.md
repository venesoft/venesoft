# Importar código del POS

## 1. Crear repo privado

[github.com/new](https://github.com/new) → nombre `pos-restaurante`, privado, sin README si subes desde local.

```bash
gh repo create venesoft/pos-restaurante --private --description "POS restaurantes"
```

## 2. Sin Git en tu PC

```bash
cd /ruta/a/tu/POS
git init && git branch -M main
git add .
git status   # sin .env, node_modules, *.sql
git commit -m "Estado inicial POS restaurante"
git remote add origin https://github.com/venesoft/pos-restaurante.git
git push -u origin main
```

## 3. Con Git existente

```bash
git remote set-url origin https://github.com/venesoft/pos-restaurante.git
git push -u origin main
```

## 4. Cursor

Clonar repo → `cp .env.example .env` → instalar deps → ejecutar en local.
