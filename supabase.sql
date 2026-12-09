-- Sistem Informasi Manajemen Siswa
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

-- ============================================================
-- TAMBAHAN: Absensi + waktu server otomatis (aman dijalankan ulang)
-- ============================================================

-- Absensi harian: satu baris per kelas per bulan (status per siswa disimpan ringkas)
create table if not exists public.absensi (
  kelas      text        not null,
  bulan      text        not null,                 -- format YYYY-MM
  data       jsonb       not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (kelas, bulan)
);

alter table public.absensi enable row level security;
grant select, insert, update, delete on public.absensi to anon, authenticated;

drop policy if exists "absensi_select" on public.absensi;
drop policy if exists "absensi_insert" on public.absensi;
drop policy if exists "absensi_update" on public.absensi;
drop policy if exists "absensi_delete" on public.absensi;
create policy "absensi_select" on public.absensi for select to anon, authenticated using (true);
create policy "absensi_insert" on public.absensi for insert to anon, authenticated with check (true);
create policy "absensi_update" on public.absensi for update to anon, authenticated using (true) with check (true);
create policy "absensi_delete" on public.absensi for delete to anon, authenticated using (true);

-- Waktu ubah diisi server (supaya pengecekan perubahan data hemat kuota dan akurat)
create or replace function public.set_updated_at() returns trigger
language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists records_set_updated_at on public.records;
create trigger records_set_updated_at before insert or update on public.records
  for each row execute function public.set_updated_at();

drop trigger if exists absensi_set_updated_at on public.absensi;
create trigger absensi_set_updated_at before insert or update on public.absensi
  for each row execute function public.set_updated_at();
