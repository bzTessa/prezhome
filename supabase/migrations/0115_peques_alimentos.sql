-- Espacio «Peques»: alimentos que cada peque ya ha probado
-- ({"egg": "2026-12-07", ...}). Columna nueva en home_people, que ya tiene
-- sus políticas por hogar: no cambia la seguridad.
alter table public.home_people
  add column if not exists tried_foods jsonb not null default '{}'::jsonb;
