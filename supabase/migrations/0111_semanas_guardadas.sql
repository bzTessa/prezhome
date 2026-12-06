-- Semanas del plan guardadas como favoritas ("Semana de invierno"): las
-- comidas de una semana por día de la semana, para volver a ponerlas en otra
-- semana con un toque. Solo las ve y toca el hogar. Idempotente.
create table if not exists public.plan_saved_weeks (
  id          uuid primary key default gen_random_uuid(),
  home_id     uuid not null references public.homes (id) on delete cascade,
  name        text not null check (length(name) between 1 and 60),
  -- [{weekday 1-7, meal_type, position, recipe_id?, ready_meal_id?, servings?}]
  meals       jsonb not null default '[]'::jsonb
              check (jsonb_typeof(meals) = 'array'
                     and jsonb_array_length(meals) <= 100),
  created_by  uuid references auth.users (id) on delete set null,
  created_at  timestamptz not null default now()
);

create index if not exists plan_saved_weeks_home_idx
  on public.plan_saved_weeks (home_id, created_at desc);

alter table public.plan_saved_weeks enable row level security;

drop policy if exists psw_select on public.plan_saved_weeks;
create policy psw_select on public.plan_saved_weeks
  for select using (home_id = public.auth_home_id());
drop policy if exists psw_insert on public.plan_saved_weeks;
create policy psw_insert on public.plan_saved_weeks
  for insert with check (home_id = public.auth_home_id());
drop policy if exists psw_update on public.plan_saved_weeks;
create policy psw_update on public.plan_saved_weeks
  for update using (home_id = public.auth_home_id())
  with check (home_id = public.auth_home_id());
drop policy if exists psw_delete on public.plan_saved_weeks;
create policy psw_delete on public.plan_saved_weeks
  for delete using (home_id = public.auth_home_id());

grant select, insert, update, delete on public.plan_saved_weeks to authenticated;
