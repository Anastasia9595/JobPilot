-- Erste Migration: settings, jobs, applications mit user_id und Row Level Security.
-- Jede Person sieht und ändert nur ihre eigenen Zeilen (user_id = auth.uid()).
-- n8n nutzt den Service-Key (umgeht RLS) und muss user_id beim Schreiben selbst setzen.

-- Hilfsfunktion: updated_at automatisch setzen
create or replace function public.set_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- Einstellungen (eine Zeile pro Person)
create table public.settings (
  user_id uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  search_profile jsonb not null default '{}'::jsonb,   -- Rollen, Stichwörter, Ausschlusswörter
  region text,
  max_travel_minutes integer check (max_travel_minutes is null or max_travel_minutes > 0),
  min_score integer not null default 60 check (min_score between 0 and 100),
  sources jsonb not null default '{}'::jsonb,          -- Quellen an/aus
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Stellenvorschläge
create table public.jobs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  source text not null,
  external_url text not null,
  title text not null,
  company text,
  location text,
  description text,
  score integer check (score is null or score between 0 and 100),
  score_reason text,
  travel_minutes integer check (travel_minutes is null or travel_minutes >= 0),
  status text not null default 'new' check (status in ('new', 'saved', 'dismissed')),
  dismiss_reason text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  -- verhindert doppelte Anzeigen; n8n schreibt per Upsert auf (user_id, external_url)
  unique (user_id, external_url)
);

-- Bewerbungen (Kanban-Spalten)
create table public.applications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  job_id uuid not null references public.jobs (id) on delete cascade,
  status text not null default 'draft'
    check (status in ('draft', 'applied', 'interview_1', 'interview_2', 'offer', 'rejected')),
  applied_at timestamptz,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, job_id)
);

create index jobs_user_status_idx on public.jobs (user_id, status);
create index applications_user_status_idx on public.applications (user_id, status);
create index applications_job_idx on public.applications (job_id);

create trigger settings_set_updated_at before update on public.settings
  for each row execute function public.set_updated_at();
create trigger jobs_set_updated_at before update on public.jobs
  for each row execute function public.set_updated_at();
create trigger applications_set_updated_at before update on public.applications
  for each row execute function public.set_updated_at();

-- Row Level Security
alter table public.settings enable row level security;
alter table public.jobs enable row level security;
alter table public.applications enable row level security;

create policy "settings: eigene Zeilen" on public.settings
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

create policy "jobs: eigene Zeilen" on public.jobs
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- Eine Bewerbung darf nur zu einem eigenen Job gehören
create policy "applications: eigene Zeilen" on public.applications
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check (
    (select auth.uid()) = user_id
    and exists (
      select 1 from public.jobs j
      where j.id = job_id and j.user_id = (select auth.uid())
    )
  );

-- Live-Updates für die App
alter publication supabase_realtime add table public.jobs, public.applications;
