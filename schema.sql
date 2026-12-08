-- Jalankan di Supabase SQL Editor.
create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  username_masked text not null,
  category text not null,
  evidence_url text,
  summary text not null,
  status text not null default 'Dalam Peninjauan'
    check (status in ('Dalam Peninjauan','Dilaporkan','Terselesaikan')),
  created_at timestamptz not null default now(),
  reviewed_at timestamptz
);

alter table public.reports enable row level security;

-- Publik hanya boleh membaca catatan yang sudah disetujui sebagai publik.
create policy "public_read_reports"
on public.reports for select
to anon, authenticated
using (status in ('Dilaporkan','Terselesaikan'));

-- Siapa pun boleh mengirim laporan ke antrean; data belum publik karena status default.
create policy "public_submit_reports"
on public.reports for insert
to anon, authenticated
with check (status = 'Dalam Peninjauan');

-- Admin juga boleh membaca semua laporan, termasuk yang masih dalam peninjauan.
create policy "admin_read_all_reports"
on public.reports for select
to authenticated
using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

-- Admin: buat user melalui Supabase Authentication.
-- Policy update/delete di bawah membatasi operasi kepada user yang memiliki
-- metadata role = admin.
create policy "admin_update_reports"
on public.reports for update
to authenticated
using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin')
with check ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

create policy "admin_delete_reports"
on public.reports for delete
to authenticated
using ((auth.jwt() -> 'user_metadata' ->> 'role') = 'admin');

-- Opsional: index pencarian dasar.
create index if not exists reports_status_idx on public.reports(status);
create index if not exists reports_category_idx on public.reports(category);
