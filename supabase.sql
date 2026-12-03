-- Выполнить в Supabase: SQL Editor -> Run
create table if not exists public.tables (
  id         text primary key,
  name       text    not null default '',
  state      text,
  expires_at bigint,
  updated_at bigint  not null default 0,
  deleted    boolean not null default false
);

grant select, insert, update, delete on public.tables to anon;

alter table public.tables enable row level security;

drop policy if exists "public read/write" on public.tables;
create policy "public read/write" on public.tables
  for all to anon using (true) with check (true);

alter table public.tables replica identity full;
alter publication supabase_realtime add table public.tables;

-- Обновление для уже созданной таблицы (перетаскивание столов):
alter table public.tables add column if not exists pos bigint not null default 0;
