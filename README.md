# Programas de asignatura · Postgrado FAHU USACH

> **Trasladado (20-12-2026).** La plataforma vive ahora en el repositorio `vipfahu/inicio`, carpeta `programas-asignatura/`, y se publica en https://vipfahu.netlify.app/asignaturas. El desarrollo continúa allí; su documentación está en el `README.md` de ese repositorio. Este repositorio solo conserva el historial y un `index.html` que redirige. Lo que sigue describe el estado anterior al traslado.

Plataforma para ver y registrar los programas de asignatura de los planes de estudio de los 16 programas de postgrado de la Facultad de Humanidades de la Universidad de Santiago de Chile.

- **Vista pública:** plan de estudios por programa (semestre a semestre), documento asociado a cada ramo y estado de vigencia por año (vigente, por confirmar, falta).
- **Edición (con ingreso):** cargar, reemplazar y versionar programas de asignatura (PDF o Word), cambiar el estado por año, agregar y editar asignaturas e importar la matriz de un programa desde Excel.

## Arquitectura

- Página estática (`index.html`) publicada en GitHub Pages.
- Datos en Supabase, proyecto `normativa-postgrados` (el mismo del panel FAHU):
  - `cf_programas`: los 16 programas (tabla compartida con la plataforma de cursos).
  - `pa_asignaturas`: ramos de cada plan (semestre, orden, nombre, código, carácter).
  - `pa_documentos`: versiones de cada programa de asignatura; una marcada como `actual`.
  - `pa_revisiones`: estado por asignatura y año (`vigente`, `por_confirmar`, `falta`) con nota.
  - Bucket de almacenamiento `asignaturas` (lectura pública, máx. 20 MB por archivo).
- Permisos: lectura pública; escritura solo para quien tenga `puede_editar('asignaturas')`, es decir, administradores generales del panel o perfiles con acceso `edicion`/`administracion` en la plataforma `asignaturas` (tabla `accesos`).
- Ingreso: código de un solo uso enviado por correo (Supabase Auth, sin crear cuentas nuevas).

## Dar acceso de edición a una persona

La persona debe tener cuenta en el panel FAHU. Luego, en el editor SQL de Supabase:

```sql
insert into public.accesos (perfil, plataforma, nivel)
select id, 'asignaturas', 'edicion' from public.perfiles where lower(correo) = lower('persona@usach.cl')
on conflict (perfil, plataforma) do update set nivel = excluded.nivel;
```

Si aún no tiene cuenta, primero hay que invitarla desde el panel FAHU: esta plataforma no crea cuentas.

## Continuar el desarrollo

Ver `RETOMAR.md` (instalación en otro ordenador) y `CLAUDE.md` (contexto técnico y pendientes).

## Importar la matriz de un programa

Planilla con columnas `Semestre`, `Asignatura` y una columna por año (`2025`, `2026`…). «Ok» se lee como vigente; «Confirmar…» como por confirmar; «Enviar…» como falta. Las asignaturas existentes se actualizan por nombre.
