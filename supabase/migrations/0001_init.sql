create table tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid(),
  title text not null,
  is_done boolean not null default false,
  created_at timestamptz not null default now()
);

alter table tasks enable row level security;

grant select, insert, update on tasks to authenticated;

create policy "read own tasks"
on tasks
for select
to authenticated
using (user_id = auth.uid());

create policy "insert own tasks"
on tasks
for insert
to authenticated
with check (user_id = auth.uid());

create policy "update own tasks"
on tasks
for update
to authenticated
with check (user_id = auth.uid());
