-- ============================================================================
-- PrezHome · Comparar súpers: la palabra buscada, antes que su prefijo
-- ============================================================================
-- Cada consulta trae como mucho 25 productos por súper. Ordenados solo por
-- "empieza por", "sal" se llenaba de salsas y salmorejo y la sal de verdad no
-- llegaba a la app: El Corte Inglés salía con "Sal de ajo 70 g" a 42 €/kg.
-- Ahora va primero lo que tiene la palabra entera (o su plural).
-- ============================================================================

create or replace function public.compare_catalog_basket(
  p_stores text[],
  p_queries text[]
)
returns table (
  query_idx int,
  store text,
  product_id text,
  name text,
  brand text,
  size text,
  price numeric,
  unit_price numeric,
  unit text,
  ean text,
  member_price numeric,
  image_url text
)
language sql
stable
security invoker
set search_path = public
as $$
  with qs as (
    select q.idx::int as idx,
           array(
             select regexp_replace(w, '[^a-z0-9]', '', 'g')
             from unnest(string_to_array(lower(q.words), ' ')) w
             where regexp_replace(w, '[^a-z0-9]', '', 'g') <> ''
           ) as ws
    from unnest(p_queries[1:60]) with ordinality as q(words, idx)
  )
  select q.idx, s.store, p.product_id, p.name, p.brand, p.size, p.price,
         p.unit_price, p.unit, p.ean, p.member_price, p.image_url
  from qs q
  cross join unnest(p_stores[1:20]) as s(store)
  cross join lateral (
    select sp.product_id, sp.name, sp.brand, sp.size, sp.price,
           sp.unit_price, sp.unit, sp.ean, sp.member_price, sp.image_url
    from public.supermarket_products sp
    where sp.store = s.store
      and sp.price is not null
      -- La primera palabra va aparte para que use el índice de trigramas.
      and sp.name_normalized ilike '%' || q.ws[1] || '%'
      and sp.name_normalized ilike all (
        select '%' || w || '%' from unnest(q.ws) w
      )
    -- Primero lo que empieza por la PALABRA buscada (o su plural), luego lo
    -- que la contiene como palabra y después lo que solo empieza por esas
    -- letras: "sal" ya no se llena de "salsa…" y "salmorejo" antes de llegar
    -- a la sal. Dentro, los que traen precio unitario y los nombres cortos.
    order by (sp.name_normalized ~ ('^' || q.ws[1] || '(s|es)?\M')) desc,
             (sp.name_normalized ~ ('\m' || q.ws[1] || '(s|es)?\M')) desc,
             (sp.name_normalized like q.ws[1] || '%') desc,
             (sp.unit_price is not null) desc,
             length(sp.name_normalized)
    limit 25
  ) p
  where cardinality(q.ws) > 0;
$$;
