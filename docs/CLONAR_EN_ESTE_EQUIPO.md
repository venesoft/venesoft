# Tener el repo POS en este equipo (Cursor Cloud)

## Si el agente no encuentra tu repo

Desde aquí solo se ve **`venesoft/venesoft`** con la plantilla. Si tu repo es otro nombre u otra cuenta, hay que:

1. **Dar acceso al agente** en Cursor: conectar el repositorio correcto en la configuración del Cloud Agent / Background Agent.
2. **Invitar al acceso de GitHub** si es privado: Settings del repo → Collaborators, o acceso del token/instalación de GitHub App de Cursor.
3. **Pasar la URL exacta** del repo en el chat, por ejemplo:
   `https://github.com/venesoft/pos-restaurante.git`

## Clonar con script (cuando tengas la URL)

En la terminal del workspace:

```bash
chmod +x scripts/sync-from-github.sh
./scripts/sync-from-github.sh https://github.com/TU_USUARIO/TU_REPO.git main
```

## En tu PC con Cursor (desktop)

```bash
git clone https://github.com/TU_USUARIO/TU_REPO.git
cd TU_REPO
cp .env.example .env
# instalar deps y abrir carpeta en Cursor
```

## Comprobar que GitHub tiene el código

En el navegador: `https://github.com/TU_USUARIO/TU_REPO` — debe existir y mostrar archivos (no vacío).
