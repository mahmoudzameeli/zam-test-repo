create table if not exists public.cards (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.users(id) on delete cascade,
  title text not null,
  body text,
  accent_color text,
  created_at timestamptz not null default now()
);

create index if not exists cards_user_id_idx on public.cards (user_id);

alter table public.cards enable row level security;

drop policy if exists "Allow anon read cards" on public.cards;

create policy "Allow anon read cards"
  on public.cards
  for select
  to anon, authenticated
  using (true);

insert into public.cards (user_id, title, body, accent_color)
select u.id, 'Member pass', 'All-access community events', 'deepPurple'
from public.users u
where u.email = 'alice@example.com'
  and not exists (
    select 1 from public.cards c where c.user_id = u.id and c.title = 'Member pass'
  );

insert into public.cards (user_id, title, body, accent_color)
select u.id, 'Parking permit', 'Level B2 · Zone 4', 'teal'
from public.users u
where u.email = 'bob@example.com'
  and not exists (
    select 1 from public.cards c where c.user_id = u.id and c.title = 'Parking permit'
  );

insert into public.cards (user_id, title, body, accent_color)
select u.id, 'Loyalty', '1240 points · Gold tier', 'amber'
from public.users u
where u.email = 'carol@example.com'
  and not exists (
    select 1 from public.cards c where c.user_id = u.id and c.title = 'Loyalty'
  );

insert into public.cards (user_id, title, body, accent_color)
select u.id, 'Visitor badge', 'Expires end of day', 'blueGrey'
from public.users u
where u.email = 'alice@example.com'
  and not exists (
    select 1 from public.cards c where c.user_id = u.id and c.title = 'Visitor badge'
  );
