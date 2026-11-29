-- Amelia foundation: manual, trusted membership provisioning; no self-promotion.
create table public.boron_members (
 user_id uuid primary key references auth.users(id) on delete cascade,
 role text not null check(role in ('owner','member')),
 created_at timestamptz not null default now()
);
create table public.boron_state (
 id integer primary key check(id=1),
 locked boolean not null default true,
 announcement text not null default '' check(char_length(announcement)<=1000)
);
insert into public.boron_state(id) values(1);
create table public.boron_items (
 user_id uuid not null references auth.users(id) on delete cascade,
 kind text not null check(kind in ('settings','note','file','task','layout')),
 item_id uuid not null default gen_random_uuid(),
 title text not null default '' check(char_length(title)<=200),
 data jsonb not null default '{}' check(jsonb_typeof(data)='object' and octet_length(data::text)<=262144),
 updated_at timestamptz not null default now(),
 primary key(user_id,kind,item_id)
);
alter table public.boron_members enable row level security;
alter table public.boron_state enable row level security;
alter table public.boron_items enable row level security;
revoke all on public.boron_members,public.boron_state,public.boron_items from public,anon,authenticated;
grant select on public.boron_members to authenticated;
grant select on public.boron_state to authenticated;
grant update(locked,announcement) on public.boron_state to authenticated;
grant select,insert,update,delete on public.boron_items to authenticated;
create policy member_self on public.boron_members for select to authenticated using(user_id=(select auth.uid()));
create policy state_read on public.boron_state for select to authenticated using(exists(select 1 from public.boron_members m where m.user_id=(select auth.uid())));
create policy state_owner on public.boron_state for update to authenticated using(exists(select 1 from public.boron_members m where m.user_id=(select auth.uid()) and m.role='owner')) with check(exists(select 1 from public.boron_members m where m.user_id=(select auth.uid()) and m.role='owner'));
create policy item_access on public.boron_items for all to authenticated
using(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)))
with check(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
