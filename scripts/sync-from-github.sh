#!/usr/bin/env bash
# Clona tu repo POS en este workspace (Cursor Cloud).
# Uso: ./scripts/sync-from-github.sh https://github.com/USUARIO/NOMBRE_REPO.git [rama]
set -euo pipefail

REPO_URL="${1:?Falta URL del repo, ej: https://github.com/venesoft/pos-restaurante.git}"
BRANCH="${2:-main}"
WORKDIR="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"

cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT

echo "Clonando $REPO_URL (rama: $BRANCH) ..."
if [ "$BRANCH" = "main" ] || [ "$BRANCH" = "master" ]; then
  git clone --depth 1 --branch "$BRANCH" "$REPO_URL" "$TMP/repo" 2>/dev/null || \
    git clone --depth 1 "$REPO_URL" "$TMP/repo"
else
  git clone --depth 1 --branch "$BRANCH" "$REPO_URL" "$TMP/repo"
fi

echo "Sincronizando en $WORKDIR ..."
shopt -s dotglob
for item in "$WORKDIR"/*; do
  base="$(basename "$item")"
  [ "$base" = ".git" ] && continue
  rm -rf "$item"
done

cp -a "$TMP/repo"/. "$WORKDIR/"

if [ -d "$TMP/repo/.git" ]; then
  rm -rf "$WORKDIR/.git"
  cp -a "$TMP/repo/.git" "$WORKDIR/.git"
fi

cd "$WORKDIR"
git status
echo "Listo. Revisa .env (cp .env.example .env) e instala dependencias de tu stack."
