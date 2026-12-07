-- «Lo de cada día»: lo que en casa se hace o se toma a diario (kéfir, yogur
-- casero, pan, café…). Se define una vez y la app lo lleva sola: fila en Hoy
-- con «Hecho» (descuenta ingredientes de En casa y lo deja en la Nevera),
-- apunte en el diario de quien lo toma, gasto diario en En casa y aviso en
-- Compra antes de que se acabe. Idempotente.

create table if not exists public.daily_items (
  id          uuid primary key default gen_random_uuid(),
  home_id     uuid not null references public.homes (id) on delete cascade,
  name        text not null check (length(trim(name)) between 1 and 80),
  -- Casero: receta con la que se hace (una tanda = la receta tal cual).
  recipe_id   uuid references public.recipes (id) on delete set null,
  -- Cada cuántos días se hace; null = no se hace en casa (se compra).
  every_days  int check (every_days between 1 and 60),
  -- Lo que sale de una tanda (p. ej. 1 L) y lo que toma cada persona al día.
  batch_qty   numeric check (batch_qty > 0),
  unit        text not null default 'ml' check (length(unit) <= 20),
  portion_qty numeric check (portion_qty > 0),
  -- Quién lo toma: ids de profiles (diario) y de home_people (cuentan para
  -- el gasto, sin diario).
  takers      uuid[] not null default '{}',
  meal_type   text not null default 'breakfast'
              check (meal_type in ('breakfast', 'lunch', 'snack', 'dinner')),
  -- Calorías de una toma (de la receta o a mano); sin ellas no va al diario.
  portion_kcal numeric check (portion_kcal >= 0),
  log_to_diary boolean not null default true,
  active      boolean not null default true,
  created_by  uuid references auth.users (id) on delete set null,
  created_at  timestamptz not null default now()
);

create index if not exists daily_items_home_idx on public.daily_items (home_id);

-- Un día de cada cosa: cuándo se hizo (y quién) y cuándo se descontó lo que
-- se tomó, para que el gasto se reste una sola vez por hogar.
create table if not exists public.daily_item_days (
  item_id     uuid not null references public.daily_items (id) on delete cascade,
  home_id     uuid not null references public.homes (id) on delete cascade,
  day         date not null,
  made_at     timestamptz,
  made_by     uuid references auth.users (id) on delete set null,
  consumed_at timestamptz,
  primary key (item_id, day)
);

create index if not exists daily_item_days_home_idx
  on public.daily_item_days (home_id, day);

alter table public.daily_items enable row level security;
alter table public.daily_item_days enable row level security;

drop policy if exists di_select on public.daily_items;
create policy di_select on public.daily_items
  for select using (home_id = public.auth_home_id());
drop policy if exists di_insert on public.daily_items;
create policy di_insert on public.daily_items
  for insert with check (home_id = public.auth_home_id());
drop policy if exists di_update on public.daily_items;
create policy di_update on public.daily_items
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists di_delete on public.daily_items;
create policy di_delete on public.daily_items
  for delete using (home_id = public.auth_home_id());

drop policy if exists did_select on public.daily_item_days;
create policy did_select on public.daily_item_days
  for select using (home_id = public.auth_home_id());
drop policy if exists did_insert on public.daily_item_days;
create policy did_insert on public.daily_item_days
  for insert with check (home_id = public.auth_home_id());
drop policy if exists did_update on public.daily_item_days;
create policy did_update on public.daily_item_days
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists did_delete on public.daily_item_days;
create policy did_delete on public.daily_item_days
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.daily_items to authenticated;
grant select, insert, update, delete on public.daily_item_days to authenticated;
