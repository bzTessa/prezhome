-- ============================================================================
-- PrezHome · Caché compartida de fotos de recetas hechas con IA
-- ============================================================================
-- Las fotos de platos que genera Gemini (botón «Generar foto con IA» y el
-- script que pre-genera los platos típicos) se guardan una vez en el bucket
-- público recipe-photos y se apuntan aquí. Cualquier hogar con una receta
-- parecida («Lentejas con chorizo» ↔ «Lentejas de la abuela con chorizo») la
-- reutiliza al instante, sin gastar cuota ni llamar a Unsplash/Pexels.
--
-- Escritura: solo la Edge Function recipe-photo y el script de pre-generación
-- (service_role, que salta RLS). La app solo lee.
-- ============================================================================

create extension if not exists pg_trgm with schema extensions;

-- Bucket público: las fotos se ven con su URL directa. Sin políticas de
-- escritura en storage.objects: solo service_role sube.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values (
  'recipe-photos',
  'recipe-photos',
  true,
  1048576,
  array['image/jpeg', 'image/webp']
)
on conflict (id) do nothing;

create table if not exists public.recipe_photo_cache (
  id uuid primary key default gen_random_uuid(),
  -- Palabras importantes del título, sin acentos ni relleno
  -- («lentejas chorizo»). Ver supabase/functions/recipe-photo/cache_match.ts.
  normalized_title text not null,
  title text not null,
  ingredients_text text,
  image_url text not null unique,
  created_at timestamptz not null default now()
);

create index if not exists recipe_photo_cache_title_trgm
  on public.recipe_photo_cache
  using gin (normalized_title extensions.gin_trgm_ops);

alter table public.recipe_photo_cache enable row level security;

drop policy if exists recipe_photo_cache_read on public.recipe_photo_cache;
create policy recipe_photo_cache_read on public.recipe_photo_cache
  for select to anon, authenticated
  using (true);

-- Este proyecto no da privilegios por defecto a las tablas nuevas.
grant select on public.recipe_photo_cache to anon, authenticated;
grant all on public.recipe_photo_cache to service_role;

-- Fotos guardadas con título parecido a q (pg_trgm), las más parecidas
-- primero. La función recipe-photo decide después si el plato es el mismo.
create or replace function public.match_recipe_photos(
  q text,
  exclude_urls text[] default '{}',
  max_rows int default 8
)
returns table (normalized_title text, title text, image_url text, sim real)
language sql
stable
set search_path = public, extensions
as $$
  select c.normalized_title, c.title, c.image_url,
         similarity(c.normalized_title, q) as sim
  from public.recipe_photo_cache c
  where c.normalized_title % q
    and not (c.image_url = any (coalesce(exclude_urls, '{}')))
  order by sim desc, c.created_at desc
  limit least(greatest(max_rows, 1), 20);
$$;

revoke all on function public.match_recipe_photos(text, text[], int) from public;
grant execute on function public.match_recipe_photos(text, text[], int)
  to service_role;
