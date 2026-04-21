-- ============================================================
-- Segundo Cérebro — Supabase Migration
-- Execute este SQL no SQL Editor do seu projeto Supabase
-- ============================================================

-- Tabela de Notas
create table if not exists public.notes (
  id            text         primary key,
  user_id       uuid         not null references auth.users(id) on delete cascade,
  title         text         not null default '',
  content       text         not null default '',
  tags          text[]       not null default '{}',
  created_at    timestamptz  not null default now(),
  updated_at    timestamptz  not null default now()
);

-- Tabela de Tarefas
create table if not exists public.tasks (
  id             text         primary key,
  user_id        uuid         not null references auth.users(id) on delete cascade,
  title          text         not null default '',
  description    text         not null default '',
  status         text         not null default 'open'
                              check (status in ('open', 'progress', 'done')),
  tags           text[]       not null default '{}',
  linked_note_id text         references public.notes(id) on delete set null,
  created_at     timestamptz  not null default now(),
  updated_at     timestamptz  not null default now()
);

-- Índices
create index if not exists notes_user_updated on public.notes(user_id, updated_at desc);
create index if not exists tasks_user_updated on public.tasks(user_id, updated_at desc);
create index if not exists tasks_linked_note  on public.tasks(linked_note_id);

-- Row Level Security — cada usuário vê apenas seus próprios dados
alter table public.notes enable row level security;
alter table public.tasks enable row level security;

create policy "notes: owner full access"
  on public.notes for all
  using  (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "tasks: owner full access"
  on public.tasks for all
  using  (auth.uid() = user_id)
  with check (auth.uid() = user_id);
