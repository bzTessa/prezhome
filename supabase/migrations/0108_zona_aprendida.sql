-- Dónde guarda cada hogar un producto cuando lo cambió de sitio a mano
-- (el helado que la app puso en la Nevera y se pasó al Congelador). La app
-- lo pone ahí la próxima vez que entra en casa. No incluye tápers ni platos
-- (solo productos). La clave es el nombre normalizado en el cliente
-- (ShelfLife.normalizedName). Idempotente.
create table if not exists public.product_zone_prefs (
  home_id         uuid not null references public.homes (id) on delete cascade,
  name_normalized text not null,
  zone            text not null check (
    zone in ('Despensa', 'Nevera', 'Congelador', 'Especias', 'Bebidas',
             'Limpieza', 'Hogar')
  ),
  updated_at      timestamptz not null default now(),
  primary key (home_id, name_normalized)
);

alter table public.product_zone_prefs enable row level security;

drop policy if exists pzp_select on public.product_zone_prefs;
create policy pzp_select on public.product_zone_prefs
  for select using (home_id = public.auth_home_id());
drop policy if exists pzp_insert on public.product_zone_prefs;
create policy pzp_insert on public.product_zone_prefs
  for insert with check (home_id = public.auth_home_id());
drop policy if exists pzp_update on public.product_zone_prefs;
create policy pzp_update on public.product_zone_prefs
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists pzp_delete on public.product_zone_prefs;
create policy pzp_delete on public.product_zone_prefs
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.product_zone_prefs to authenticated;
