-- Tiendas propias: verdulerías, carnicerías, mercados… que no son una cadena.
-- En homes.supermarkets se guardan como 'tienda:<Nombre>' y su ficha
-- (dirección y punto en el mapa) vive aquí. Los tickets de esas tiendas
-- cuentan en "Comparar súpers" para el propio hogar. Idempotente.

-- Clave estable del nombre de una tienda: sin tildes, sin "S.L."/"S.A." y
-- con guiones ("CARNICERÍA PACO, S.L." → "carniceria-paco"). La app usa la
-- misma regla (Supermarket.ownSlug).
create or replace function public.own_store_slug(p_name text)
returns text
language sql
immutable
set search_path = public
as $$
  select nullif(array_to_string(array(
    select w
    from unnest(string_to_array(regexp_replace(
      replace(translate(lower(coalesce(p_name, '')),
                        'áàäâéèëêíìïîóòöôúùüûñç',
                        'aaaaeeeeiiiioooouuuunc'), '.', ''),
      '[^a-z0-9]+', ' ', 'g'), ' ')) with ordinality as x(w, n)
    where w <> ''
      and w not in ('sl', 'sa', 'slu', 'sll', 'cb', 'scp', 'sccl', 'slne')
    order by n
  ), '-'), '')
$$;

-- Cadena de un ticket solo por palabras enteras (0087 buscaba trozos y
-- "Frutas Valdivia" salía como Aldi, que ahora sería una tienda propia).
create or replace function public.store_key_for_merchant(p_merchant text)
returns text
language sql
immutable
set search_path = public
as $$
  select case
    when m ~ '\mmercadona\M' then 'mercadona'
    when m ~ '\mcarrefour\M' then 'carrefour'
    when m ~ '\mlidl\M' then 'lidl'
    when m ~ '\malcampo\M' then 'alcampo'
    when m ~ '\mauchan\M' then 'auchan'
    when m ~ '\meroski\M' then 'eroski'
    when m ~ '\mconsum\M' then 'consum'
    when m ~ '\mahorramas\M' then 'ahorramas'
    when m ~ '\mbon ?area\M' then 'bonarea'
    when m ~ '\maldi\M' then 'aldi'
    when m ~ '\mcorte ingles\M' or m ~ '\m(hipercor|supercor)\M' then 'elcorteingles'
    when m ~ '\mgadis\M' then 'gadis'
    when m ~ '\mcaprabo\M' then 'caprabo'
    when m ~ '\mcondis\M' then 'condis'
    when m ~ '\mhiperdino\M' then 'hiperdino'
    when m ~ '\mcontinente\M' then 'continente'
    when m ~ '\mpingo ?doce\M' then 'pingodoce'
    when m ~ '\mrewe\M' then 'rewe'
    when m ~ '\medeka\M' then 'edeka'
    when m ~ '\mkaufland\M' then 'kaufland'
    when m ~ '\messelunga\M' then 'esselunga'
    when m ~ '\mleclerc\M' then 'leclerc'
    when m ~ '\mintermarche\M' then 'intermarche'
    when m ~ '\mdia\M' then 'dia'
    when m ~ '\mbm\M' then 'bm'
    when m ~ '\mspar\M' then 'spar'
  end
  from (
    select translate(lower(coalesce(p_merchant, '')),
                     'áàäâéèëêíìïîóòöôúùüûñç',
                     'aaaaeeeeiiiioooouuuunc') as m
  ) x
$$;

create table if not exists public.local_stores (
  id         uuid primary key default gen_random_uuid(),
  home_id    uuid not null references public.homes (id) on delete cascade,
  name       text not null check (char_length(name) between 1 and 80),
  slug       text generated always as (public.own_store_slug(name)) stored,
  address    text check (address is null or char_length(address) <= 200),
  lat        double precision check (lat is null or lat between -90 and 90),
  lon        double precision check (lon is null or lon between -180 and 180),
  -- Si está, otros hogares la ven al buscar súpers cerca (solo nombre,
  -- dirección y punto; nunca qué hogar la añadió ni sus precios).
  shared     boolean not null default true,
  created_at timestamptz not null default now(),
  unique (home_id, name)
);

create index if not exists local_stores_home_idx on public.local_stores (home_id);
create index if not exists local_stores_geo_idx
  on public.local_stores (lat, lon) where shared and lat is not null;

alter table public.local_stores enable row level security;

drop policy if exists local_stores_select on public.local_stores;
create policy local_stores_select on public.local_stores
  for select using (home_id = public.auth_home_id());
drop policy if exists local_stores_insert on public.local_stores;
create policy local_stores_insert on public.local_stores
  for insert with check (home_id = public.auth_home_id());
drop policy if exists local_stores_update on public.local_stores;
create policy local_stores_update on public.local_stores
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists local_stores_delete on public.local_stores;
create policy local_stores_delete on public.local_stores
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.local_stores to authenticated;

-- Tiendas propias compartidas cerca de un punto (radio en metros, máx. 5 km).
-- Sin home_id: si varias casas añaden la misma tienda sale una sola vez.
create or replace function public.local_stores_near(
  p_lat double precision,
  p_lon double precision,
  p_radius_m int default 2000
)
returns table (
  name text,
  address text,
  lat double precision,
  lon double precision,
  distance_m int
)
language sql
stable
security definer
set search_path = public
as $$
  with r as (select least(greatest(coalesce(p_radius_m, 2000), 100), 5000) as m),
  c as (
    select s.slug, s.name, s.address, s.lat, s.lon, s.created_at,
           (6371000 * 2 * asin(sqrt(
             power(sin(radians(s.lat - p_lat) / 2), 2) +
             cos(radians(p_lat)) * cos(radians(s.lat)) *
             power(sin(radians(s.lon - p_lon) / 2), 2)
           )))::int as d
    from public.local_stores s, r
    where s.shared and s.lat is not null and s.lon is not null
      and s.lat between p_lat - r.m / 111000.0 and p_lat + r.m / 111000.0
  ),
  near as (
    select distinct on (c.slug) c.name, c.address, c.lat, c.lon, c.d
    from c, r
    where c.d <= r.m and auth.uid() is not null
    order by c.slug, c.d, c.created_at
  )
  select * from near order by d limit 40
$$;

revoke all on function public.local_stores_near(double precision, double precision, int)
  from public, anon;
grant execute on function public.local_stores_near(double precision, double precision, int)
  to authenticated;

-- Precios de tickets por tienda (0087) + tiendas propias: un ticket de una
-- tienda que no es una cadena conocida cuenta como 'tienda:<slug>', pero
-- solo para el propio hogar (no se mezcla con otras casas).
create or replace function public.ticket_store_prices(p_queries text[])
returns table (
  query_idx int,
  store text,
  name_normalized text,
  price numeric,
  homes int,
  own boolean
)
language sql
stable
security definer
set search_path = public
as $$
  with me as (
    select h.id as home_id, h.country_code
    from public.homes h
    where h.id = public.auth_home_id()
  ),
  qs as (
    select q.idx::int as idx,
           array(
             select regexp_replace(w, '[^a-z0-9]', '', 'g')
             from unnest(string_to_array(lower(q.words), ' ')) w
             where regexp_replace(w, '[^a-z0-9]', '', 'g') <> ''
           ) as ws
    from unnest(p_queries[1:60]) with ordinality as q(words, idx)
  ),
  raw as (
    select t.merchant,
           trim(regexp_replace(
             translate(lower(ti.name), 'áàäâéèëêíìïîóòöôúùüûñç',
                       'aaaaeeeeiiiioooouuuunc'),
             '[^a-z0-9]+', ' ', 'g')) as name_normalized,
           coalesce(
             nullif(ti.unit_price, 0),
             ti.total_price / nullif(ti.quantity, 0),
             ti.total_price
           ) as price,
           ti.home_id,
           ti.home_id = (select home_id from me) as own
    from public.ticket_items ti
    join public.tickets t on t.id = ti.ticket_id
    join public.homes h on h.id = ti.home_id
    where t.purchased_at > current_date - 120
      and h.country_code is not distinct from (select country_code from me)
      and exists (select 1 from me)
  ),
  lines as (
    select coalesce(
             public.store_key_for_merchant(r.merchant),
             case when r.own then 'tienda:' || public.own_store_slug(r.merchant) end
           ) as store,
           r.name_normalized, r.price, r.home_id, r.own
    from raw r
  ),
  matched as (
    select q.idx, l.*
    from qs q
    join lines l
      on l.store is not null
     and l.price > 0
     and l.name_normalized ilike all (
       select '%' || w || '%' from unnest(q.ws) w
     )
    where cardinality(q.ws) > 0
  ),
  own_prices as (
    select idx, store, name_normalized,
           percentile_cont(0.5) within group (order by price)::numeric as price,
           1 as homes, true as own
    from matched
    where own
    group by idx, store, name_normalized
  ),
  shared_prices as (
    select idx, store, name_normalized,
           percentile_cont(0.5) within group (order by price)::numeric as price,
           count(distinct home_id)::int as homes, false as own
    from matched
    where store not like 'tienda:%'
    group by idx, store, name_normalized
    having count(distinct home_id) >= 3
  )
  select * from own_prices
  union all
  select s.* from shared_prices s
  where not exists (
    select 1 from own_prices o
    where o.idx = s.idx and o.store = s.store
      and o.name_normalized = s.name_normalized
  )
$$;

revoke all on function public.ticket_store_prices(text[]) from public, anon;
grant execute on function public.ticket_store_prices(text[]) to authenticated;
