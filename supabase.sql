-- SMDS - Sistem Manajemen Disiplin Siswa
-- Jalankan seluruh isi file ini di Supabase: SQL Editor -> New query -> Run

create table if not exists public.records (
  koleksi    text        not null,                 -- guru, siswa, konseling, pos, neg, pres, bina, jadwal, mp, mn, mpr, set
  id         text        not null,
  data       jsonb       not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (koleksi, id)
);

create index if not exists records_koleksi_idx on public.records (koleksi);

alter table public.records enable row level security;

grant select, insert, update, delete on public.records to anon, authenticated;

drop policy if exists "records_select" on public.records;
drop policy if exists "records_insert" on public.records;
drop policy if exists "records_update" on public.records;
drop policy if exists "records_delete" on public.records;

-- Admin (login Supabase Auth = role authenticated) dan Guru (login NIP = role anon)
-- sama-sama boleh membaca dan menulis data aplikasi.
create policy "records_select" on public.records for select to anon, authenticated using (true);
create policy "records_insert" on public.records for insert to anon, authenticated with check (true);
create policy "records_update" on public.records for update to anon, authenticated using (true) with check (true);
create policy "records_delete" on public.records for delete to anon, authenticated using (true);
