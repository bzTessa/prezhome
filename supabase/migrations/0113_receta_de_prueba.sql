-- Recetas nuevas de una "semana equilibrada" de la IA: están en el plan pero
-- no en Recetas ni en el plan automático hasta que el hogar se las queda.
-- Solo una columna nueva: las políticas RLS no cambian.
alter table public.recipes
  add column if not exists trial boolean not null default false;
