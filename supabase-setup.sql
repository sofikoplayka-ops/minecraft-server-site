-- Вставь в Supabase: SQL Editor -> New query -> Run
create table reviews (
  id bigint generated always as identity primary key,
  name text not null check (char_length(name) between 1 and 32),
  stars int not null check (stars between 1 and 5),
  text text not null check (char_length(text) between 1 and 600),
  created_at timestamptz default now()
);
alter table reviews enable row level security;
create policy "все читают"        on reviews for select using (true);
create policy "все пишут"         on reviews for insert with check (true);
create policy "админ удаляет"     on reviews for delete to authenticated using (true);
