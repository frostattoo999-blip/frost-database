-- FROST DATABASE — jalankan seluruh script ini di Supabase > SQL Editor
create extension if not exists pgcrypto;

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  type text not null check (type in ('income','expense')),
  category text not null,
  amount numeric(15,2) not null check (amount >= 0),
  txn_date date not null default current_date,
  description text,
  created_at timestamptz not null default now()
);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  sku text,
  stock integer not null default 0 check (stock >= 0),
  buy_price numeric(15,2) not null default 0 check (buy_price >= 0),
  sell_price numeric(15,2) not null default 0 check (sell_price >= 0),
  created_at timestamptz not null default now()
);

create table if not exists public.contacts (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  kind text not null check (kind in ('customer','supplier')),
  phone text,
  email text,
  notes text,
  created_at timestamptz not null default now()
);

alter table public.transactions enable row level security;
alter table public.products enable row level security;
alter table public.contacts enable row level security;

drop policy if exists "owner manages own transactions" on public.transactions;
create policy "owner manages own transactions" on public.transactions
for all to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

drop policy if exists "owner manages own products" on public.products;
create policy "owner manages own products" on public.products
for all to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

drop policy if exists "owner manages own contacts" on public.contacts;
create policy "owner manages own contacts" on public.contacts
for all to authenticated using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

create index if not exists transactions_owner_date_idx on public.transactions(owner_id, txn_date desc);
create index if not exists products_owner_idx on public.products(owner_id);
create index if not exists contacts_owner_idx on public.contacts(owner_id);
