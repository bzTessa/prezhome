-- Lo que la app aprende de cada hogar (Mi hogar > Lo que ha aprendido la app).
-- Idempotente.

-- 1) Al cocinar una receta, lo que el hogar corrigió en "Descontar de En casa":
--    cuánto gasta de un producto de la despensa para la receta tal cual
--    (per_serving × veces que se cocina) o que no se toca (skip). Lo usan la
--    hoja de después de cocinar y el descuento automático del plan. La clave
--    del producto es el nombre normalizado en el cliente.
create table if not exists public.recipe_pantry_prefs (
  home_id         uuid not null references public.homes (id) on delete cascade,
  recipe_id       uuid not null references public.recipes (id) on delete cascade,
  name_normalized text not null,
  per_serving     numeric not null default 0 check (per_serving >= 0),
  unit            text not null default '',
  skip            boolean not null default false,
  updated_at      timestamptz not null default now(),
  primary key (home_id, recipe_id, name_normalized)
);

alter table public.recipe_pantry_prefs enable row level security;

drop policy if exists rpp_select on public.recipe_pantry_prefs;
create policy rpp_select on public.recipe_pantry_prefs
  for select using (home_id = public.auth_home_id());
drop policy if exists rpp_insert on public.recipe_pantry_prefs;
create policy rpp_insert on public.recipe_pantry_prefs
  for insert with check (home_id = public.auth_home_id());
drop policy if exists rpp_update on public.recipe_pantry_prefs;
create policy rpp_update on public.recipe_pantry_prefs
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists rpp_delete on public.recipe_pantry_prefs;
create policy rpp_delete on public.recipe_pantry_prefs
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.recipe_pantry_prefs to authenticated;

-- 2) Lo que trae cada envase en un súper concreto ("Huevos: 10 ud en
--    Mercadona, 12 ud en Lidl"). Manda sobre el envase general del hogar
--    (product_count_prefs.pack_size) en las listas de ese súper.
create table if not exists public.store_pack_prefs (
  home_id         uuid not null references public.homes (id) on delete cascade,
  store           text not null check (length(store) between 1 and 80),
  name_normalized text not null,
  pack_size       numeric not null check (pack_size > 0),
  pack_unit       text not null check (pack_unit in ('g', 'ml', 'ud')),
  updated_at      timestamptz not null default now(),
  primary key (home_id, store, name_normalized)
);

alter table public.store_pack_prefs enable row level security;

drop policy if exists spp_select on public.store_pack_prefs;
create policy spp_select on public.store_pack_prefs
  for select using (home_id = public.auth_home_id());
drop policy if exists spp_insert on public.store_pack_prefs;
create policy spp_insert on public.store_pack_prefs
  for insert with check (home_id = public.auth_home_id());
drop policy if exists spp_update on public.store_pack_prefs;
create policy spp_update on public.store_pack_prefs
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists spp_delete on public.store_pack_prefs;
create policy spp_delete on public.store_pack_prefs
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.store_pack_prefs to authenticated;
