#!/usr/bin/env bash
# Ejecutar DESPUÉS de crear https://github.com/venesoft/pos-restaurante (privado)
set -euo pipefail
REPO_URL="${1:-https://github.com/venesoft/pos-restaurante.git}"
BRANCH="${2:-main}"

if ! git remote get-url pos &>/dev/null; then
  git remote add pos "$REPO_URL"
else
  git remote set-url pos "$REPO_URL"
fi

echo "Push a pos-restaurante ($REPO_URL) rama $BRANCH ..."
git push -u pos "HEAD:$BRANCH"
echo "Listo. Clona en Cursor: git clone $REPO_URL"
