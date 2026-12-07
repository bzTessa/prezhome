-- Tres apartados opcionales más del hogar (homes.extras: 'guests', 'plants',
-- 'car'). Idempotente.
-- Invitados: una comida con gente en casa. Sus platos van al plan ese día
-- con las raciones de todos, lo que falta a la compra y las tareas de antes
-- y después a Tareas (task_ids, para quitarlas si se anula).
-- Plantas: cada planta con cada cuántos días se riega y se abona. Las tareas
-- de Tareas se crean solas, una por ritmo (water_task_id / feed_task_id).
-- Coche: cada coche con sus revisiones (ITV, taller, ruedas, impuesto) que
-- se repiten y avisan. El seguro del coche sigue en Facturas.

create table if not exists public.home_events (
  id          uuid primary key default gen_random_uuid(),
  home_id     uuid not null references public.homes (id) on delete cascade,
  title       text not null check (length(trim(title)) between 1 and 60),
  on_date     date not null,
  meal_type   text not null default 'dinner'
              check (meal_type in ('breakfast', 'lunch', 'dinner', 'snack')),
  -- Cuántos comen en total, contando a los de casa.
  people      int not null default 4 check (people between 1 and 60),
  recipe_ids  uuid[] not null default '{}',
  task_ids    uuid[] not null default '{}',
  notes       text check (length(notes) <= 500),
  created_at  timestamptz not null default now()
);

create index if not exists home_events_home_idx on public.home_events (home_id, on_date);

create table if not exists public.plants (
  id               uuid primary key default gen_random_uuid(),
  home_id          uuid not null references public.homes (id) on delete cascade,
  name             text not null check (length(trim(name)) between 1 and 40),
  room             text check (length(room) <= 40),
  water_every_days int check (water_every_days between 1 and 60),
  feed_every_days  int check (feed_every_days between 7 and 365),
  water_task_id    uuid,
  feed_task_id     uuid,
  notes            text check (length(notes) <= 500),
  created_at       timestamptz not null default now()
);

create index if not exists plants_home_idx on public.plants (home_id);

create table if not exists public.cars (
  id         uuid primary key default gen_random_uuid(),
  home_id    uuid not null references public.homes (id) on delete cascade,
  name       text not null check (length(trim(name)) between 1 and 40),
  plate      text check (length(plate) <= 15),
  notes      text check (length(notes) <= 500),
  created_at timestamptz not null default now()
);

create index if not exists cars_home_idx on public.cars (home_id);

create table if not exists public.car_care (
  id           uuid primary key default gen_random_uuid(),
  car_id       uuid not null references public.cars (id) on delete cascade,
  home_id      uuid not null references public.homes (id) on delete cascade,
  kind         text not null default 'other'
               check (kind in ('itv', 'service', 'tyres', 'tax', 'other')),
  title        text not null check (length(trim(title)) between 1 and 60),
  every_months int check (every_months between 1 and 120),
  next_due     date,
  last_done    date,
  -- Lo que suele costar (para sumar gastos del coche algún día).
  amount       numeric check (amount >= 0),
  created_at   timestamptz not null default now()
);

create index if not exists car_care_home_idx on public.car_care (home_id, next_due);

alter table public.home_events enable row level security;
alter table public.plants enable row level security;
alter table public.cars enable row level security;
alter table public.car_care enable row level security;

drop policy if exists home_events_all on public.home_events;
create policy home_events_all on public.home_events
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

drop policy if exists plants_all on public.plants;
create policy plants_all on public.plants
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

drop policy if exists cars_all on public.cars;
create policy cars_all on public.cars
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

drop policy if exists car_care_all on public.car_care;
create policy car_care_all on public.car_care
  for all using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());

grant select, insert, update, delete on public.home_events to authenticated;
grant select, insert, update, delete on public.plants to authenticated;
grant select, insert, update, delete on public.cars to authenticated;
grant select, insert, update, delete on public.car_care to authenticated;
