-- Foto de perfil dibujada de cada persona de casa: guarda la clave del dibujo
-- (p. ej. 'zorro' -> assets/images/av_zorro.png). Null = se ve su inicial.
-- Sin cambios de RLS: profiles solo la edita su dueño y home_people el propio
-- hogar, como ya estaba.
alter table public.profiles
  add column if not exists avatar text check (char_length(avatar) <= 40);
alter table public.home_people
  add column if not exists avatar text check (char_length(avatar) <= 40);
