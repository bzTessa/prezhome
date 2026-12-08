-- Mi congelador: qué es cada cosa del congelador y qué recetas son "de
-- congelador", para combinar piezas en un táper y planear sesiones de
-- preparar. Solo columnas nuevas, opcionales; sin cambios de permisos.
-- Idempotente.

-- kit = bolsa para cocinar (crudo, se cocina otro día); wrapped = envuelto
-- uno a uno (burritos, en film o papel de aluminio); base, protein, sauce
-- y veg = piezas para montar un táper; chopped = verdura troceada para
-- cocinar. Null = lo de siempre.
alter table public.inventory_items
  add column if not exists freezer_role text;

alter table public.recipes
  add column if not exists freezer_prep text;

do $$
begin
  if not exists (
    select 1 from pg_constraint
    where conname = 'inventory_items_freezer_role_check'
  ) then
    alter table public.inventory_items
      add constraint inventory_items_freezer_role_check
      check (freezer_role is null or freezer_role in
             ('kit', 'wrapped', 'base', 'protein', 'sauce', 'veg', 'chopped'));
  end if;
  if not exists (
    select 1 from pg_constraint
    where conname = 'recipes_freezer_prep_check'
  ) then
    alter table public.recipes
      add constraint recipes_freezer_prep_check
      check (freezer_prep is null or freezer_prep in
             ('kit', 'wrapped', 'base', 'protein', 'sauce', 'veg', 'chopped'));
  end if;
end $$;
