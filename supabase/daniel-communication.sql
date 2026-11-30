-- Daniel: private contacts and opt-in direct messaging. No existing data removed.
alter table public.boron_items drop constraint boron_items_kind_check,
add constraint boron_items_kind_check check (kind in ('settings','note','file','task','layout','document','spreadsheet','presentation','event','notebook','planner','whiteboard','contact','maildraft'));
create table public.boron_chat_profiles (
 user_id uuid primary key references public.boron_members(user_id) on delete cascade,
 display_name text not null check(char_length(btrim(display_name)) between 1 and 80),
 discoverable boolean not null default false
);
create table public.boron_messages (
 id uuid primary key default gen_random_uuid(),
 sender_id uuid not null references public.boron_members(user_id) on delete cascade,
 recipient_id uuid not null references public.boron_members(user_id) on delete cascade,
 body text not null check(char_length(btrim(body)) between 1 and 4000),
 created_at timestamptz not null default now(),
 is_read boolean not null default false,
 check(sender_id<>recipient_id)
);
create index boron_message_sender on public.boron_messages(sender_id,created_at desc,id);
create index boron_message_recipient on public.boron_messages(recipient_id,created_at desc,id);
create index boron_message_unread on public.boron_messages(recipient_id,created_at desc) where not is_read;
alter table public.boron_chat_profiles enable row level security;
alter table public.boron_messages enable row level security;
revoke all on public.boron_chat_profiles,public.boron_messages from public,anon,authenticated;
grant select on public.boron_chat_profiles,public.boron_messages to authenticated;
grant insert(user_id,display_name,discoverable),update(display_name,discoverable) on public.boron_chat_profiles to authenticated;
grant insert(sender_id,recipient_id,body),update(is_read) on public.boron_messages to authenticated;
create policy chat_profile_select on public.boron_chat_profiles for select to authenticated using (
 (user_id=(select auth.uid()) or discoverable) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy chat_profile_insert on public.boron_chat_profiles for insert to authenticated with check (
 user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy chat_profile_update on public.boron_chat_profiles for update to authenticated using (
 user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))) with check (
 user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy chat_message_select on public.boron_messages for select to authenticated using (
 (sender_id=(select auth.uid()) or recipient_id=(select auth.uid())) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy chat_message_insert on public.boron_messages for insert to authenticated with check (
 sender_id=(select auth.uid()) and not is_read and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))
 and exists(select 1 from public.boron_chat_profiles p where p.user_id=sender_id and p.discoverable)
 and exists(select 1 from public.boron_chat_profiles p where p.user_id=recipient_id and p.discoverable));
create policy chat_message_read_receipt on public.boron_messages for update to authenticated using (
 recipient_id=(select auth.uid()) and not is_read and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))) with check (
 recipient_id=(select auth.uid()) and is_read and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
