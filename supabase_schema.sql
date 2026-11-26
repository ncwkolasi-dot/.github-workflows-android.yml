-- Supabase SQL Editor में यह पूरा SQL चलाएं.
create table if not exists public.customers (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  phone text default '',
  note text default '',
  updated_at timestamptz not null default now()
);

create table if not exists public.entries (
  id uuid primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  customer_id uuid not null,
  kind text not null check (kind in ('udhar','jama')),
  amount numeric(12,2) not null check (amount > 0),
  note text default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.customers enable row level security;
alter table public.entries enable row level security;

create policy "customers owner access" on public.customers
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "entries owner access" on public.entries
  for all using (auth.uid() = user_id) with check (auth.uid() = user_id);

create index if not exists customers_user_id_idx on public.customers(user_id);
create index if not exists entries_user_id_idx on public.entries(user_id);
create index if not exists entries_customer_id_idx on public.entries(customer_id);
