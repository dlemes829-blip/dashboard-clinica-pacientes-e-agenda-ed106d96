-- Supabase schema for dashboard clinica pacientes e agenda
create extension if not exists pgcrypto;

create table if not exists public.dashboard_clinica_pacientes_e_agenda_workspaces (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid,
  name text not null,
  status text not null default 'active',
  created_at timestamptz not null default now()
);

create table if not exists public.dashboard_clinica_pacientes_e_agenda_items (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.dashboard_clinica_pacientes_e_agenda_workspaces(id) on delete cascade,
  title text not null,
  description text,
  status text not null default 'todo',
  amount numeric,
  metadata jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create table if not exists public.dashboard_clinica_pacientes_e_agenda_activity (
  id uuid primary key default gen_random_uuid(),
  workspace_id uuid references public.dashboard_clinica_pacientes_e_agenda_workspaces(id) on delete cascade,
  actor text not null default 'Agent Nexus',
  event text not null,
  created_at timestamptz not null default now()
);

alter table public.dashboard_clinica_pacientes_e_agenda_workspaces enable row level security;
alter table public.dashboard_clinica_pacientes_e_agenda_items enable row level security;
alter table public.dashboard_clinica_pacientes_e_agenda_activity enable row level security;

create policy "dashboard_clinica_pacientes_e_agenda_workspaces_read" on public.dashboard_clinica_pacientes_e_agenda_workspaces for select using (true);
create policy "dashboard_clinica_pacientes_e_agenda_items_read" on public.dashboard_clinica_pacientes_e_agenda_items for select using (true);
create policy "dashboard_clinica_pacientes_e_agenda_activity_read" on public.dashboard_clinica_pacientes_e_agenda_activity for select using (true);
