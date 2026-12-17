-- =====================================================================
--  StreetRide : schéma de la base Supabase
--  À coller dans Supabase > SQL Editor > New query, puis « Run ».
--  Le script peut être relancé sans risque (idempotent).
-- =====================================================================

-- Profil public : uniquement le pseudo (visible dans les classements)
create table if not exists public.profiles (
  id         uuid primary key references auth.users(id) on delete cascade,
  name       text not null default 'Cycliste' check (char_length(name) between 1 and 40),
  created_at timestamptz not null default now()
);

-- Réglages privés (FTP, poids, plan…) : visibles par leur seul propriétaire
create table if not exists public.profile_private (
  id         uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null default '{}'::jsonb check (octet_length(data::text) < 200000),
  updated_at timestamptz not null default now()
);

-- Parcours partagés (tracé compact + altitudes)
create table if not exists public.routes (
  id          text primary key check (char_length(id) between 8 and 64),
  name        text not null check (char_length(name) <= 200),
  data        jsonb not null check (octet_length(data::text) < 1500000),
  distance_m  integer,
  ascent_m    integer,
  created_by  uuid references public.profiles(id) on delete set null,
  created_at  timestamptz not null default now()
);

-- Sorties : statistiques + trace « fantôme » (temps/distance uniquement,
-- ni fréquence cardiaque ni position réelle de la personne)
create table if not exists public.rides (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null references public.profiles(id) on delete cascade,
  route_id    text not null references public.routes(id) on delete cascade,
  ridden_at   timestamptz not null default now(),
  duration_s  integer not null check (duration_s >= 0),
  distance_m  integer not null check (distance_m >= 0),
  ascent_m    integer,
  avg_power   integer,
  np          integer,
  finish_s    integer,            -- temps pour boucler le parcours une fois (null si non terminé)
  ghost       jsonb not null check (octet_length(ghost::text) < 300000),
  workout     jsonb,
  public      boolean not null default true,
  created_at  timestamptz not null default now()
);
create index if not exists rides_route_finish_idx on public.rides(route_id, finish_s);
create index if not exists rides_user_idx on public.rides(user_id, ridden_at desc);
create index if not exists routes_created_idx on public.routes(created_at desc);

-- ---------------------------------------------------------------------
--  Sécurité : Row Level Security
-- ---------------------------------------------------------------------
alter table public.profiles        enable row level security;
alter table public.profile_private enable row level security;
alter table public.routes          enable row level security;
alter table public.rides           enable row level security;

drop policy if exists "profiles lisibles"      on public.profiles;
drop policy if exists "profil: créer le sien"  on public.profiles;
drop policy if exists "profil: modifier le sien" on public.profiles;
create policy "profiles lisibles"        on public.profiles for select using (true);
create policy "profil: créer le sien"    on public.profiles for insert with check (auth.uid() = id);
create policy "profil: modifier le sien" on public.profiles for update using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "privé: propriétaire seulement" on public.profile_private;
create policy "privé: propriétaire seulement" on public.profile_private
  for all using (auth.uid() = id) with check (auth.uid() = id);

drop policy if exists "parcours lisibles"         on public.routes;
drop policy if exists "parcours: ajouter"         on public.routes;
drop policy if exists "parcours: supprimer le sien" on public.routes;
create policy "parcours lisibles"           on public.routes for select using (true);
create policy "parcours: ajouter"           on public.routes for insert with check (auth.uid() = created_by);
create policy "parcours: supprimer le sien" on public.routes for delete using (auth.uid() = created_by);

drop policy if exists "sorties: publiques ou miennes" on public.rides;
drop policy if exists "sorties: ajouter les miennes"  on public.rides;
drop policy if exists "sorties: modifier les miennes" on public.rides;
drop policy if exists "sorties: supprimer les miennes" on public.rides;
create policy "sorties: publiques ou miennes"  on public.rides for select using (public or auth.uid() = user_id);
create policy "sorties: ajouter les miennes"   on public.rides for insert with check (auth.uid() = user_id);
create policy "sorties: modifier les miennes"  on public.rides for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "sorties: supprimer les miennes" on public.rides for delete using (auth.uid() = user_id);

-- ---------------------------------------------------------------------
--  Création automatique du profil à l'inscription
-- ---------------------------------------------------------------------
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, name)
  values (new.id, coalesce(nullif(left(trim(new.raw_user_meta_data->>'name'), 40), ''), 'Cycliste'))
  on conflict (id) do nothing;
  return new;
end $$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function public.handle_new_user();
