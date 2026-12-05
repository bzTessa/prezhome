-- Compartir precios de los tickets: cada casa puede dejar de compartir
-- (Mi hogar > Súper). Por defecto se comparten, siempre anónimos: solo
-- medianas de productos que han comprado 3+ casas. Ahora también cuentan
-- las tiendas de barrio que la casa tiene compartidas en su ficha.
-- Idempotente.

alter table public.homes
  add column if not exists share_prices boolean not null default true;

create or replace function public.shared_product_prices()
returns table (name_normalized text, median_unit_price numeric, homes integer)
language sql
stable
security definer
set search_path = public
as $$
  select p.name_normalized,
         percentile_cont(0.5) within group (order by p.last_unit_price)::numeric,
         count(distinct p.home_id)::integer
  from public.product_prices p
  join public.homes h on h.id = p.home_id
  where p.last_unit_price > 0
    and p.last_seen > now() - interval '180 days'
    and (h.share_prices or h.id = public.auth_home_id())
  group by p.name_normalized
  having count(distinct p.home_id) >= 3
$$;

revoke all on function public.shared_product_prices() from public, anon;
grant execute on function public.shared_product_prices() to authenticated;

-- Precios de tickets por tienda (0087/0103), ahora también compartidos para
-- tiendas de barrio: el ticket de otra casa cuenta si esa casa comparte sus
-- precios y tiene la tienda en su ficha como compartida. Siguen saliendo
-- solo medianas de 3+ casas, nunca quién ni el ticket.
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
           ti.home_id = (select home_id from me) as own,
           h.share_prices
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
             case when r.own or exists (
               select 1 from public.local_stores ls
               where ls.home_id = r.home_id and ls.shared
                 and ls.slug = public.own_store_slug(r.merchant)
             ) then 'tienda:' || public.own_store_slug(r.merchant) end
           ) as store,
           r.name_normalized, r.price, r.home_id, r.own
    from raw r
    where r.own or r.share_prices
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
