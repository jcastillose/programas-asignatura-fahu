# Programas de asignatura · Postgrado FAHU USACH

> **Trasladado (20-12-2026).** La plataforma vive ahora en el repositorio `vipfahu/inicio`, carpeta `programas-asignatura/`, y se publica en https://vipfahu.netlify.app/asignaturas. El desarrollo continúa allí; su documentación está en el `README.md` de ese repositorio. Este repositorio solo conserva el historial y un `index.html` que redirige. Lo que sigue describe el estado anterior al traslado.

Contexto para retomar el desarrollo. Guía para la persona: `RETOMAR.md`. Uso y permisos: `README.md`. Este repositorio es **público**: no escribir aquí correos, claves ni datos personales.

## Qué es
Plataforma para ver y registrar los programas de asignatura de los planes de estudio de 16 postgrados. Decisiones del usuario: lectura pública, edición con ingreso, Supabase como base, interfaz minimalista (skill `top-design-web`), un programa por pestaña.

- Sitio: https://jcastillose.github.io/programas-asignatura-fahu/ (GitHub Pages, rama `main`, raíz). **Cada push a `main` publica en producción.**
- Todo el código está en `index.html`: HTML, CSS y JS sin compilación. supabase-js desde jsDelivr; SheetJS desde su CDN, solo al importar.
- Probar en local: `python3 -m http.server 8765` (o la configuración `programas` de `.claude/launch.json`). **La copia local usa la base de producción.**

## Base de datos
Proyecto Supabase `normativa-postgrados` (ref `kqtffqyqtzkderxxahls`, sa-east-1). **Es compartido y está en producción** con el panel FAHU y otras plataformas. Se reutilizó porque la organización ya tenía sus 2 proyectos gratuitos.

- Propio de esta plataforma: tablas `pa_asignaturas`, `pa_documentos`, `pa_revisiones`; funciones `pa_documento_actual`, `pa_touch`; bucket `asignaturas`.
- Compartido, no modificar sin autorización: `cf_programas` (lista de los 16), `perfiles`, `accesos`, `invitaciones`, `invit_accesos`, `puede_editar()`, `nivel_en()` y las demás tablas.
- Cambio hecho en lo compartido: se agregó `asignaturas` a las restricciones de plataforma de `accesos` e `invit_accesos`.
- `supabase/migrations/` documenta lo **ya aplicado**. No volver a ejecutarlo. Depende de las tablas compartidas, así que no levanta por sí solo un proyecto vacío.
- La clave `sb_publishable_…` de `index.html` es pública por diseño; protegen los datos las políticas RLS.

## Modelo
- «Tiene documento» (`pa_documentos.actual`) y «estado del año» (`pa_revisiones`) son independientes: un ramo puede figurar vigente sin archivo cargado.
- Sin fila en `pa_revisiones`, el estado se deduce en `estado()` de `index.html`.
- Matriz Excel: «Ok» = `vigente`; «Confirmar…» = `por_confirmar`; «Enviar…» = `falta`.
- Reemplazar un documento agrega una versión; la anterior queda en el historial.

## Estado al 20-12-2026
- Cargado: Doctorado en Historia (`cf_programas.id = 3`), 12 ramos con estados 2025 y 2026. Ningún documento. Los otros 15 programas no tienen plan.
- Verificado: vista pública en escritorio y móvil; rechazo de escrituras y cargas anónimas; lectura de la matriz con SheetJS.
- **Sin verificar:** ingreso por correo, carga real de un archivo, guardar cambios como editor, importación completa desde la interfaz.

## Pendientes, en orden

Hecho el 20-12-2026: la autoría de los documentos y de las revisiones la registra el servidor (`pa_autoria_servidor`); la página ya no pide ni muestra correos a visitantes (`pa_autores()` solo para editores); los visitantes anónimos no pueden leer `subido_correo` ni `actualizado_correo` (`pa_ocultar_autoria`). Verificado como visitante anónimo. **Sin verificar:** el modo editor (ver quién subió) porque requiere ingreso por correo.
1. Probar el ingreso. Revisar en Supabase Auth que la plantilla incluya `{{ .Token }}` y que la URL del sitio esté entre las de redirección. Son ajustes compartidos con el panel.
2. Probar como editor: cargar, reemplazar, recuperar y eliminar un PDF.
3. Importar las matrices de los 15 programas restantes (las aporta el usuario).
4. Ver si el panel FAHU (repo `panel-fahu`) ofrece la plataforma `asignaturas` al dar permisos.
5. Diseño, opcional: línea de tiempo entre semestres, transición entre programas, página 404.

## Reglas
- Autorización explícita del usuario antes de cambiar la base, los ajustes de Auth o publicar.
- Respaldar las tablas `pa_*` antes de modificarlas y verificar después.
- Todo SQL nuevo se guarda también en `supabase/migrations/`.
