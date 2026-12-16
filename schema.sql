-- Supabase SQL Editor: run once. All user data is protected with RLS.
create table if not exists public.tasks (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 title text not null check (char_length(title) between 1 and 160),
 project text not null default 'Kişisel', priority text not null default 'Normal' check(priority in ('Acil','Önemli','Normal')),
 due_at timestamptz, notes text not null default '', done boolean not null default false,
 notified_at timestamptz, created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
create index if not exists tasks_user_due on public.tasks(user_id,due_at);
create table if not exists public.push_subscriptions (
 id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade,
 endpoint text not null unique, subscription jsonb not null, created_at timestamptz not null default now()
);
alter table public.tasks enable row level security;
alter table public.push_subscriptions enable row level security;
revoke all on public.tasks, public.push_subscriptions from anon;
grant select,insert,update,delete on public.tasks to authenticated;
grant select,insert,update,delete on public.push_subscriptions to authenticated;
drop policy if exists tasks_own on public.tasks;
create policy tasks_own on public.tasks for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
drop policy if exists push_own on public.push_subscriptions;
create policy push_own on public.push_subscriptions for all to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
-- Enable Realtime for tasks from Supabase Dashboard > Database > Publications > supabase_realtime.

-- V3 sync migration, safe to run after original schema:
alter table public.tasks add column if not exists client_key text;
create unique index if not exists tasks_user_client_key on public.tasks(user_id,client_key);

-- Unified sync columns
alter table public.tasks add column if not exists deleted boolean not null default false;
alter table public.tasks add column if not exists client_updated_at timestamptz;
create unique index if not exists tasks_user_client_key on public.tasks(user_id,client_key);
