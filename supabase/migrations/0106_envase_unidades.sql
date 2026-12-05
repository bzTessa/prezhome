-- Envases que se cuentan por unidades: una caja de 2 coulants, una docena de
-- huevos. El hogar puede apuntar "2 ud" en "Lo que trae cada envase…" y la
-- compra cuenta cajas enteras; la despensa recibe las unidades. Idempotente.
alter table public.product_count_prefs
  drop constraint if exists product_count_prefs_pack_check;
alter table public.product_count_prefs
  add constraint product_count_prefs_pack_check check (
    (pack_size is null and pack_unit is null)
    or (pack_size > 0 and pack_unit in ('g', 'ml', 'ud'))
  );
