-- Foto opcional de una tienda propia (verdulería, carnicería…), para su
-- insignia en la app. Solo la ve el hogar: local_stores_near no la devuelve.
alter table public.local_stores
  add column if not exists photo_url text
  check (photo_url is null or char_length(photo_url) <= 500);
