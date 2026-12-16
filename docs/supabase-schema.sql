-- FREELIGHT EC サイト用 Supabase スキーマ（Step 1 決定版）
-- 前提:
-- - 商品/在庫/注文の正本はDB
-- - stock は実数(integer, NULL可): NULL=在庫管理しない / 0=売切れ / 1-3=残りわずか / 4以上=在庫あり
-- - 公開表示はアプリ側で stock から判定する
-- - 管理者(owner/staff)は同権限。初期ユーザーはSupabase Authで手動作成し、profilesに登録する
-- - 注文作成はサーバー経由（service role）で行い、匿名の直接insertは許可しない

-- 1. カテゴリ（当面8件固定運用。管理画面では商品から選ぶだけ）
create table if not exists public.categories (
  id bigint primary key,
  name text not null,
  slug text unique,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 2. 商品
create table if not exists public.products (
  id bigint primary key,
  title text not null,
  description_html text not null default '',
  category_id bigint not null references public.categories(id),
  price_ex_tax integer not null check (price_ex_tax >= 0),
  price_incl_tax integer not null check (price_incl_tax >= 0),
  stock integer check (stock is null or stock >= 0), -- NULL=管理対象外, 0=売切れ, 1..=実在庫数
  is_new boolean not null default false,
  images text[] not null default '{}',
  is_published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 3. 管理ユーザー（Supabase Authユーザーと紐づけ）
create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null default 'staff' check (role in ('owner', 'staff')),
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- 4. 注文
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  order_number text unique not null,
  customer_name text not null,
  email text not null,
  phone text,
  address text not null,
  note text,
  items jsonb not null,
  total_ex_tax integer not null check (total_ex_tax >= 0),
  total_incl_tax integer not null check (total_incl_tax >= 0),
  status text not null default 'pending_payment'
    check (status in ('pending_payment', 'paid', 'shipped', 'cancelled')),
  payment_deadline timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- updated_at 自動更新
create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $fn$
begin
  new.updated_at = now();
  return new;
end;
$fn$;

drop trigger if exists categories_set_updated_at on public.categories;
create trigger categories_set_updated_at
before update on public.categories
for each row execute function public.set_updated_at();

drop trigger if exists products_set_updated_at on public.products;
create trigger products_set_updated_at
before update on public.products
for each row execute function public.set_updated_at();

drop trigger if exists profiles_set_updated_at on public.profiles;
create trigger profiles_set_updated_at
before update on public.profiles
for each row execute function public.set_updated_at();

drop trigger if exists orders_set_updated_at on public.orders;
create trigger orders_set_updated_at
before update on public.orders
for each row execute function public.set_updated_at();

-- 管理者判定（RLS用）
create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $fn$
  select exists (
    select 1
    from public.profiles p
    where p.user_id = auth.uid()
      and p.role in ('owner', 'staff')
  )
$fn$;

-- RLS
alter table public.categories enable row level security;
alter table public.products   enable row level security;
alter table public.profiles   enable row level security;
alter table public.orders     enable row level security;

-- categories: 公開閲覧OK / 書き込みは管理者のみ
drop policy if exists "public read categories" on public.categories;
create policy "public read categories"
on public.categories for select
using (true);

drop policy if exists "admin insert categories" on public.categories;
create policy "admin insert categories"
on public.categories for insert
to authenticated
with check (public.is_admin());

drop policy if exists "admin update categories" on public.categories;
create policy "admin update categories"
on public.categories for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "admin delete categories" on public.categories;
create policy "admin delete categories"
on public.categories for delete
to authenticated
using (public.is_admin());

-- products: 公開中のみ閲覧OK / 書き込みは管理者のみ
drop policy if exists "public read published products" on public.products;
create policy "public read published products"
on public.products for select
using (is_published = true);

drop policy if exists "admin read all products" on public.products;
create policy "admin read all products"
on public.products for select
to authenticated
using (public.is_admin());

drop policy if exists "admin insert products" on public.products;
create policy "admin insert products"
on public.products for insert
to authenticated
with check (public.is_admin());

drop policy if exists "admin update products" on public.products;
create policy "admin update products"
on public.products for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "admin delete products" on public.products;
create policy "admin delete products"
on public.products for delete
to authenticated
using (public.is_admin());

-- profiles: 本人は自分を読める / 管理者は全件読める。書き込みは管理者のみ（初期登録はSQLで可）
drop policy if exists "read own profile" on public.profiles;
create policy "read own profile"
on public.profiles for select
to authenticated
using (user_id = auth.uid() or public.is_admin());

drop policy if exists "admin insert profiles" on public.profiles;
create policy "admin insert profiles"
on public.profiles for insert
to authenticated
with check (public.is_admin());

drop policy if exists "admin update profiles" on public.profiles;
create policy "admin update profiles"
on public.profiles for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "admin delete profiles" on public.profiles;
create policy "admin delete profiles"
on public.profiles for delete
to authenticated
using (public.is_admin());

-- orders: 一般ユーザーの直接アクセス不可。管理者のみ閲覧/更新。
-- 注文作成はサーバー経由（service role）で行うため、anon/authenticated向けinsert policyは作らない。
drop policy if exists "admin read orders" on public.orders;
create policy "admin read orders"
on public.orders for select
to authenticated
using (public.is_admin());

drop policy if exists "admin update orders" on public.orders;
create policy "admin update orders"
on public.orders for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

-- インデックス
create index if not exists products_category_idx on public.products(category_id);
create index if not exists products_published_idx on public.products(is_published);
create index if not exists products_created_idx on public.products(created_at desc);
create index if not exists orders_status_idx on public.orders(status);
create index if not exists orders_created_idx on public.orders(created_at desc);

-- Table grants are separate from RLS policies. Admin requests need SELECT
-- for the order list/details and UPDATE for status changes; is_admin() in the
-- policies still limits those operations to owner/staff profiles.
grant select, update on table public.orders to authenticated;
