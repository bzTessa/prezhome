-- Apartados opcionales del hogar: cada casa enciende solo lo que tiene
-- (homes.extras: 'pets', 'bills'; más adelante 'plants', 'car'…).
-- Mascotas: ficha, comida (a la compra cuando se acaba), veterinario y
-- cuidados que se repiten (vacunas, desparasitación) con aviso.
-- Facturas y contratos: luz, agua, internet, seguros… con lo que cuestan y
-- la fecha de renovación, con aviso antes. Idempotente.

alter table public.homes
  add column if not exists extras text[] not null default '{}';

create table if not exists public.pets (
  id             uuid primary key default gen_random_uuid(),
  home_id        uuid not null references public.homes (id) on delete cascade,
  name           text not null check (length(trim(name)) between 1 and 40),
  kind           text not null default 'dog'
                 check (kind in ('dog', 'cat', 'bird', 'fish', 'rodent', 'other')),
  birth_date     date,
  -- Lo que come: nombre para la compra y cada cuántos días se acaba.
  food_name      text check (length(food_name) <= 80),
  food_days      int check (food_days between 1 and 365),
  food_bought_on date,
  vet_name       text check (length(vet_name) <= 80),
  vet_phone      text check (length(vet_phone) <= 30),
  notes          text check (length(notes) <= 500),
  created_at     timestamptz not null default now()
);

create index if not exists pets_home_idx on public.pets (home_id);

-- Cuidados que se repiten: cuándo toca la próxima vez y cada cuántos meses.
create table if not exists public.pet_care (
  id           uuid primary key default gen_random_uuid(),
  pet_id       uuid not null references public.pets (id) on delete cascade,
  home_id      uuid not null references public.homes (id) on delete cascade,
  kind         text not null default 'other'
               check (kind in ('vaccine', 'deworm_in', 'deworm_out', 'checkup', 'grooming', 'other')),
  title        text not null check (length(trim(title)) between 1 and 60),
  every_months int check (every_months between 1 and 60),
  next_due     date,
  last_done    date,
  created_at   timestamptz not null default now()
);

create index if not exists pet_care_home_idx on public.pet_care (home_id, next_due);

create table if not exists public.home_bills (
  id           uuid primary key default gen_random_uuid(),
  home_id      uuid not null references public.homes (id) on delete cascade,
  kind         text not null default 'other'
               check (kind in ('power', 'water', 'gas', 'internet', 'mobile',
                               'home_insurance', 'car_insurance', 'health_insurance',
                               'life_insurance', 'rent', 'mortgage', 'subscription',
                               'other')),
  company      text check (length(company) <= 80),
  amount       numeric check (amount >= 0),
  -- Cada cuántos meses se paga (1 mensual, 2 bimestral, 3, 6, 12 anual).
  every_months int not null default 1 check (every_months between 1 and 12),
  renews_on    date,
  notice_days  int not null default 30 check (notice_days between 0 and 120),
  phone        text check (length(phone) <= 30),
  reference    text check (length(reference) <= 80),
  notes        text check (length(notes) <= 500),
  created_at   timestamptz not null default now()
);

create index if not exists home_bills_home_idx on public.home_bills (home_id);

alter table public.pets enable row level security;
alter table public.pet_care enable row level security;
alter table public.home_bills enable row level security;

drop policy if exists pets_all on public.pets;
create policy pets_all on public.pets
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

drop policy if exists pet_care_all on public.pet_care;
create policy pet_care_all on public.pet_care
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

drop policy if exists home_bills_all on public.home_bills;
create policy home_bills_all on public.home_bills
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

grant select, insert, update, delete on public.pets to authenticated;
grant select, insert, update, delete on public.pet_care to authenticated;
grant select, insert, update, delete on public.home_bills to authenticated;
