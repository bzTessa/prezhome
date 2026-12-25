-- Nombre y dibujo de quien vive en tu hogar.
--
-- profiles solo deja ver los perfiles de la casa con is_public = true (el
-- perfil físico es privado, 0003). Pero el nombre y el dibujo hacen falta
-- para todo lo compartido: la pareja salía como «Miembro» en Mi hogar, no se
-- le podían asignar tareas ni aparecía en el reparto. Esta función da SOLO
-- id, nombre y dibujo de los miembros del propio hogar; el resto del perfil
-- sigue privado.
create or replace function public.home_member_names()
returns table (id uuid, full_name text, avatar text)
language sql
stable
security definer
set search_path = public
as $$
  select p.id, p.full_name, p.avatar
  from public.profiles p
  where p.home_id is not null
    and p.home_id = public.auth_home_id();
$$;

revoke all on function public.home_member_names() from public, anon;
grant execute on function public.home_member_names() to authenticated;
