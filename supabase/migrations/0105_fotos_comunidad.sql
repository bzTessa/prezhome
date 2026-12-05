-- Fotos de producto hechas con el móvil, compartidas con todos (Tessa,
-- 2026-12-05) tras revisarlas con la IA. Solo las guarda la función
-- product-photo-share (service role) después de que Gemini compruebe que
-- sale solo el producto, sin personas ni cosas personales. Desde la app se
-- siguen pudiendo insertar únicamente fotos de Open Food Facts.
-- Idempotente.

alter table public.product_photo_shared
  drop constraint if exists product_photo_shared_url_check;
alter table public.product_photo_shared
  add constraint product_photo_shared_url_check check (
    url ~ '^https://images\.openfoodfacts\.(org|net)/'
    or url ~ '^https://[a-z0-9]+\.supabase\.co/storage/v1/object/public/recipe-images/[0-9a-f-]{36}/shop_[0-9]+\.(jpg|png)$'
  );

-- La app solo puede insertar fotos de OFF; las del móvil pasan por la IA.
drop policy if exists pps_insert on public.product_photo_shared;
create policy pps_insert on public.product_photo_shared
  for insert to authenticated
  with check (url ~ '^https://images\.openfoodfacts\.(org|net)/');
