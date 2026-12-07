-- Edad de las personas de casa sin cuenta: grupo (adulto, adolescente, niño,
-- bebé) y, para niños y bebés, fecha de nacimiento aproximada. Sirve para las
-- raciones del plan y para abrir lo de los peques solo en casas con niños.
-- Sin cambios de RLS: home_people ya está limitada al propio hogar (0053).
alter table public.home_people
  add column if not exists kind text not null default 'adult'
    check (kind in ('adult', 'teen', 'child', 'baby')),
  add column if not exists birth_date date;
