create table if not exists public.wa_numbers (id uuid primary key default gen_random_uuid(), user_id uuid not null references auth.users(id) on delete cascade, registration_date date not null, name text not null, phone text not null, status text not null default 'AKTIF' check(status in ('AKTIF','SEDANG DI GUNAKAN','BLOKIR')), device text, expiry_date date, created_at timestamptz not null default now());
create index if not exists wa_numbers_user_id_idx on public.wa_numbers(user_id);
alter table public.wa_numbers enable row level security;
drop policy if exists "read own" on public.wa_numbers; create policy "read own" on public.wa_numbers for select to authenticated using(auth.uid()=user_id);
drop policy if exists "insert own" on public.wa_numbers; create policy "insert own" on public.wa_numbers for insert to authenticated with check(auth.uid()=user_id);
drop policy if exists "update own" on public.wa_numbers; create policy "update own" on public.wa_numbers for update to authenticated using(auth.uid()=user_id) with check(auth.uid()=user_id);
drop policy if exists "delete own" on public.wa_numbers; create policy "delete own" on public.wa_numbers for delete to authenticated using(auth.uid()=user_id);
-- Matikan public signups di Supabase Auth. Buat admin secara manual melalui Authentication > Users.
