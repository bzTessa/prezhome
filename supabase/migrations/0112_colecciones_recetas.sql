-- Colecciones de recetas propias del hogar ("Recetas de la abuela", "Cocidos")
-- y cómo se ordena el recetario por secciones. Idempotente.

-- 1) Colecciones propias. Son del hogar: las ve y edita toda la casa.
create table if not exists public.recipe_collections (
  id          uuid primary key default gen_random_uuid(),
  home_id     uuid not null references public.homes (id) on delete cascade,
  name        text not null check (length(btrim(name)) between 1 and 60),
  created_by  uuid default auth.uid() references auth.users (id) on delete set null,
  created_at  timestamptz not null default now()
);
create index if not exists recipe_collections_home_idx
  on public.recipe_collections (home_id);

-- 2) Qué recetas hay en cada colección. Una receta puede estar en varias.
create table if not exists public.recipe_collection_items (
  collection_id uuid not null references public.recipe_collections (id) on delete cascade,
  recipe_id     uuid not null references public.recipes (id) on delete cascade,
  home_id       uuid not null references public.homes (id) on delete cascade,
  added_at      timestamptz not null default now(),
  primary key (collection_id, recipe_id)
);
create index if not exists recipe_collection_items_home_idx
  on public.recipe_collection_items (home_id);
create index if not exists recipe_collection_items_recipe_idx
  on public.recipe_collection_items (recipe_id);

-- 3) Orden y visibilidad de las secciones del recetario (propias, automáticas
--    y por tipo de comida). section_key: 'col:<uuid>', 'auto:<clave>',
--    'meal:<tipo>', 'usual'... También guarda las sugerencias descartadas
--    ('suggest:<clave>' con hidden = true).
create table if not exists public.recipe_sections (
  home_id     uuid not null references public.homes (id) on delete cascade,
  section_key text not null check (length(section_key) between 1 and 80),
  position    integer not null default 0,
  hidden      boolean not null default false,
  updated_at  timestamptz not null default now(),
  primary key (home_id, section_key)
);

alter table public.recipe_collections enable row level security;
alter table public.recipe_collection_items enable row level security;
alter table public.recipe_sections enable row level security;

drop policy if exists rcol_select on public.recipe_collections;
create policy rcol_select on public.recipe_collections
  for select using (home_id = public.auth_home_id());
drop policy if exists rcol_insert on public.recipe_collections;
create policy rcol_insert on public.recipe_collections
  for insert with check (home_id = public.auth_home_id());
drop policy if exists rcol_update on public.recipe_collections;
create policy rcol_update on public.recipe_collections
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists rcol_delete on public.recipe_collections;
create policy rcol_delete on public.recipe_collections
  for delete using (home_id = public.auth_home_id());

-- Al añadir, la colección y la receta tienen que ser del propio hogar.
drop policy if exists rcoli_select on public.recipe_collection_items;
create policy rcoli_select on public.recipe_collection_items
  for select using (home_id = public.auth_home_id());
drop policy if exists rcoli_insert on public.recipe_collection_items;
create policy rcoli_insert on public.recipe_collection_items
  for insert with check (
    home_id = public.auth_home_id()
    and exists (
      select 1 from public.recipe_collections c
      where c.id = collection_id and c.home_id = public.auth_home_id()
    )
    and exists (
      select 1 from public.recipes r
      where r.id = recipe_id and r.home_id = public.auth_home_id()
    )
  );
drop policy if exists rcoli_delete on public.recipe_collection_items;
create policy rcoli_delete on public.recipe_collection_items
  for delete using (home_id = public.auth_home_id());

drop policy if exists rsec_select on public.recipe_sections;
create policy rsec_select on public.recipe_sections
  for select using (home_id = public.auth_home_id());
drop policy if exists rsec_insert on public.recipe_sections;
create policy rsec_insert on public.recipe_sections
  for insert with check (home_id = public.auth_home_id());
drop policy if exists rsec_update on public.recipe_sections;
create policy rsec_update on public.recipe_sections
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists rsec_delete on public.recipe_sections;
create policy rsec_delete on public.recipe_sections
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.recipe_collections to authenticated;
grant select, insert, delete on public.recipe_collection_items to authenticated;
grant select, insert, update, delete on public.recipe_sections to authenticated;
