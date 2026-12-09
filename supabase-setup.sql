-- Ortho Case Sheet: one-time database setup.
-- Paste into Supabase → SQL Editor → New query → Run.

-- 1) Patients table: each row belongs to the logged-in user who created it.
create table if not exists public.patients (
  id          text primary key,
  owner       uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data        jsonb not null,
  updated_at  timestamptz not null default now()
);
alter table public.patients enable row level security;
grant select, insert, update, delete on public.patients to authenticated;
revoke all on public.patients from anon;

drop policy if exists "own patients" on public.patients;
create policy "own patients" on public.patients
  for all to authenticated
  using (owner = auth.uid())
  with check (owner = auth.uid());

-- 2) Private photo bucket: files live under <user id>/..., only that user can read/write them.
insert into storage.buckets (id, name, public)
values ('photos', 'photos', false)
on conflict (id) do nothing;

drop policy if exists "own photos" on storage.objects;
create policy "own photos" on storage.objects
  for all to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
