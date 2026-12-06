-- Tamaño del envase en cada línea de ticket ("500 g", "1,5 L"). Sin él, una
-- ensaladilla grande y una pequeña parecían el mismo producto con el precio
-- doblado. product_aliases lo recuerda por texto del ticket para rellenarlo
-- solo la próxima vez. Solo columnas nuevas: las políticas RLS no cambian.
alter table public.ticket_items
  add column if not exists pack_size text
  check (pack_size is null or char_length(pack_size) <= 20);

alter table public.product_aliases
  add column if not exists pack_size text
  check (pack_size is null or char_length(pack_size) <= 20);
