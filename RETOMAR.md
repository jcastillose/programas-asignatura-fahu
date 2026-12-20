# Retomar el proyecto en otro ordenador

> **Trasladado (20-12-2026).** La plataforma vive ahora en el repositorio `vipfahu/inicio`, carpeta `programas-asignatura/`, y se publica en https://vipfahu.netlify.app/asignaturas. El desarrollo continúa allí; su documentación está en el `README.md` de ese repositorio. Este repositorio solo conserva el historial y un `index.html` que redirige. Lo que sigue describe el estado anterior al traslado.

La plataforma y sus datos ya están en línea (GitHub Pages y Supabase). En el otro ordenador solo hacen falta el código y tus accesos.

## 1. Accesos
- **GitHub:** la cuenta `jcastillose`, dueña del repositorio.
- **Supabase:** la cuenta con acceso a la organización «Vicedecanato de Investigación y Postgrado FAHU».
- **Claude:** la misma cuenta de siempre, con el conector de Supabase activo en claude.ai.

Este proyecto no necesita otras claves ni archivos secretos.

## 2. Programas
Git, Python 3 y GitHub CLI. En un Mac con Homebrew:

```bash
brew install git gh python3
```

```bash
gh auth login
```

```bash
gh auth setup-git
```

## 3. Poner el código en su lugar
Con el disco Renegade conectado, descomprime el paquete y copia la carpeta `programas-asignatura` a:

```
/Volumes/Renegade/web/usach-humanidades/desarrollos/programas-asignatura
```

Sin Renegade sirve cualquier carpeta. La carpeta incluye el historial de Git y la conexión con GitHub. Antes de trabajar, ábrela en Terminal y trae lo último:

```bash
git pull
```

## 4. Verla en local

```bash
python3 -m http.server 8765
```

Abre http://localhost:8765. **La copia local usa los datos reales:** lo que edites ahí cambia la plataforma publicada.

## 5. Seguir con Claude
Abre la carpeta en Claude Code y escribe:

> Lee CLAUDE.md y RETOMAR.md. Comprueba el estado del repositorio, del sitio y de las tablas pa_* en solo lectura, dime qué cambió y seguimos con el primer pendiente.

La conversación original y la memoria de Claude no se trasladan; `CLAUDE.md` recoge lo necesario.

## 6. Publicar cambios
Cada envío a la rama `main` actualiza el sitio en uno o dos minutos:

```bash
git add -A
```

```bash
git commit -m "Describe el cambio"
```

```bash
git push
```

Los pendientes están en `CLAUDE.md`. El primero conviene resolverlo **antes de cargar documentos**.
