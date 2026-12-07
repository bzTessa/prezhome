-- Modo «nos vamos»: fechas del viaje del hogar y la lista para cerrar la
-- casa ({"done": [claves hechas], "custom": [textos añadidos]}). Mientras
-- dura, el plan no pone comidas y los avisos de cocina se callan.
-- Solo columnas en homes (ya con su RLS). Idempotente.

alter table public.homes
  add column if not exists away_from date,
  add column if not exists away_until date,
  add column if not exists away_checklist jsonb not null default '{}'::jsonb;
