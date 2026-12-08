-- Casa por habitaciones y papeles importantes. Sin cambios de RLS: las
-- columnas nuevas heredan las políticas y permisos de sus tablas.
--
-- tasks.zone: dónde se hace la tarea (null = la app la deduce del nombre;
-- 'all' = toda la casa). tasks.steps: pasos del «repaso» de una habitación
-- (lista de textos «Paso: detalle»); con pasos, la tarea se hace paso a paso.
alter table public.tasks add column if not exists zone text;
alter table public.tasks add column if not exists steps jsonb;

alter table public.tasks drop constraint if exists tasks_zone_check;
alter table public.tasks add constraint tasks_zone_check check (
  zone is null or zone in
    ('kitchen', 'bathroom', 'bedroom', 'living', 'laundry', 'outside', 'all')
);
alter table public.tasks drop constraint if exists tasks_steps_check;
alter table public.tasks add constraint tasks_steps_check check (
  steps is null or (
    jsonb_typeof(steps) = 'array' and jsonb_array_length(steps) <= 30
  )
);

-- Ficha de la casa: papeles importantes (DNI, pasaporte, escrituras...).
-- detail sigue siendo la nota; location = dónde está el original,
-- backup = dónde está la copia, doc_group = identidad, salud, dinero o casa.
-- valid_until = caduca (como la garantía de los electrodomésticos).
alter table public.home_info add column if not exists location text;
alter table public.home_info add column if not exists backup text;
alter table public.home_info add column if not exists doc_group text;

alter table public.home_info drop constraint if exists home_info_location_check;
alter table public.home_info add constraint home_info_location_check
  check (location is null or char_length(location) <= 120);
alter table public.home_info drop constraint if exists home_info_backup_check;
alter table public.home_info add constraint home_info_backup_check
  check (backup is null or char_length(backup) <= 120);
alter table public.home_info drop constraint if exists home_info_doc_group_check;
alter table public.home_info add constraint home_info_doc_group_check
  check (doc_group is null or doc_group in ('identity', 'health', 'money', 'home'));

alter table public.home_info drop constraint if exists home_info_kind_check;
alter table public.home_info add constraint home_info_kind_check
  check (kind in ('wifi', 'contact', 'appliance', 'note', 'document'));
