-- Papeles: de quién es cada uno (nombre de alguien de casa; null = de la casa).
alter table public.home_info
  add column if not exists owner text check (length(owner) <= 60);

-- Facturas: qué día del mes se cobra (1-31; null = sin día fijo).
alter table public.home_bills
  add column if not exists pay_day smallint check (pay_day between 1 and 31);
