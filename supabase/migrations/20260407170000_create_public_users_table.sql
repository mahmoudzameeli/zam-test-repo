create table if not exists public.users (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  email text not null unique,
  created_at timestamptz not null default now()
);

alter table public.users enable row level security;

drop policy if exists "Allow anon read users" on public.users;

create policy "Allow anon read users"
  on public.users
  for select
  to anon, authenticated
  using (true);

insert into public.users (name, email)
values
  ('Alice Johnson', 'alice@example.com'),
  ('Bob Smith', 'bob@example.com'),
  ('Carol Davis', 'carol@example.com')
on conflict (email) do nothing;
