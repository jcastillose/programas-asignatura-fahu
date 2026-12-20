-- PENDIENTE: todavía no aplicado.
-- Aplicar solo después de publicar el index.html que pide columnas explícitas:
-- con la versión anterior, que usa select("*"), el sitio dejaría de cargar.
-- Al aplicarlo, mover este archivo a supabase/migrations/ con su número de versión.
revoke select on public.pa_documentos from anon, authenticated;
grant select (id, asignatura, version_anio, ruta, archivo, tamano, actual, nota, subido_en)
  on public.pa_documentos to anon, authenticated;

revoke select on public.pa_revisiones from anon, authenticated;
grant select (asignatura, anio, estado, nota, actualizado)
  on public.pa_revisiones to anon, authenticated;
