-- Semana de cole de cada peque: días de comedor, almuerzo que se lleva y
-- extraescolares ({"canteen":[1,2,3,4,5],"snack_days":[...],"snack":[...],
-- "fillings":[...],"activities":[{"name","days","time","bring"}],
-- "holidays_until":"YYYY-MM-DD"}). Columna nueva en home_people, que ya
-- tiene sus políticas por hogar: no cambia la seguridad. Idempotente.
alter table public.home_people
  add column if not exists school jsonb not null default '{}'::jsonb;
