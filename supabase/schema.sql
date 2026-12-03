create table if not exists public.fit_control_state (
 user_id uuid primary key references auth.users(id) on delete cascade,
 state jsonb not null check (jsonb_typeof(state) = 'object'),
 updated_at timestamptz not null default now()
);
alter table public.fit_control_state enable row level security;
revoke all on public.fit_control_state from anon, authenticated;
grant select, insert, update, delete on public.fit_control_state to authenticated;
drop policy if exists own_state on public.fit_control_state;
create policy own_state on public.fit_control_state for all to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);