-- Botiquín (apartado opcional, homes.extras 'meds'): los medicamentos de
-- casa con su caducidad, lo que queda y para quién son. Lo ve todo el hogar.
-- Los avisos de toma son PRIVADOS: solo los ve y los recibe quien los pone.
-- La app no da consejos médicos: solo guarda lo que la persona apunta.
-- Idempotente.

create table if not exists public.medicines (
  id          uuid primary key default gen_random_uuid(),
  home_id     uuid not null references public.homes (id) on delete cascade,
  name        text not null check (length(trim(name)) between 1 and 80),
  form        text not null default 'pills'
              check (form in ('pills', 'syrup', 'sachets', 'drops', 'cream',
                              'spray', 'inhaler', 'firstaid', 'other')),
  -- Lo que queda (pastillas, sobres, ml…). Null = no se cuenta.
  units_left  numeric check (units_left >= 0),
  -- Unidades de una caja: al comprar una, se suman.
  pack_units  numeric check (pack_units > 0),
  -- Aviso de que se acaba cuando quedan estas o menos.
  low_at      numeric check (low_at >= 0),
  expires_on  date,
  -- Para quién: una persona con cuenta o sin cuenta; las dos nulas = de todos.
  for_user    uuid references public.profiles (id) on delete set null,
  for_person  uuid references public.home_people (id) on delete set null,
  notes       text check (length(notes) <= 300),
  created_at  timestamptz not null default now()
);

create index if not exists medicines_home_idx on public.medicines (home_id);

create table if not exists public.medicine_reminders (
  id           uuid primary key default gen_random_uuid(),
  home_id      uuid not null references public.homes (id) on delete cascade,
  user_id      uuid not null default auth.uid()
               references auth.users (id) on delete cascade,
  medicine_id  uuid not null references public.medicines (id) on delete cascade,
  -- Horas del día, 'HH:MM'.
  times        text[] not null default '{}'
               check (cardinality(times) between 1 and 6),
  -- Lo que se toma, como lo apunta la persona ("1 pastilla", "5 ml").
  dose         text check (length(dose) <= 40),
  until_on     date,
  created_at   timestamptz not null default now()
);

create index if not exists medicine_reminders_user_idx
  on public.medicine_reminders (user_id);
create index if not exists medicine_reminders_medicine_idx
  on public.medicine_reminders (medicine_id);

alter table public.medicines enable row level security;
alter table public.medicine_reminders enable row level security;

drop policy if exists medicines_all on public.medicines;
create policy medicines_all on public.medicines
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

-- Solo su dueño, y dentro de su hogar.
drop policy if exists medicine_reminders_own on public.medicine_reminders;
create policy medicine_reminders_own on public.medicine_reminders
  for all using (user_id = (select auth.uid()) and home_id = public.auth_home_id())
  with check (user_id = (select auth.uid()) and home_id = public.auth_home_id());

grant select, insert, update, delete on public.medicines to authenticated;
grant select, insert, update, delete on public.medicine_reminders to authenticated;
