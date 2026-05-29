# Desarrollo remoto (GitHub + Cursor)

## Primera vez en otro PC

1. Git, Cursor, runtime del stack.
2. `git clone https://github.com/venesoft/pos-restaurante.git`
3. `cp .env.example .env` (no copiar .env por Git).
4. Instalar dependencias y probar arranque.

## Ramas

- `main` — estable
- `feature/nombre` — cambios; Pull Request antes de merge

## Autenticación GitHub

**SSH:** `ssh-keygen -t ed25519` → añadir clave en GitHub → `git remote set-url origin git@github.com:venesoft/pos-restaurante.git`

**CLI:** `gh auth login` → `gh repo clone venesoft/pos-restaurante`

## Sincronizar secretos

Usar gestor de contraseñas o archivo cifrado; nunca commitear `.env`.

## Cursor Cloud

Mismo remoto GitHub en desktop y agente en la nube; `git pull` antes de trabajar.
