alter table public.boron_items drop constraint boron_items_kind_check,
add constraint boron_items_kind_check check (kind in ('settings','note','file','task','layout','document','spreadsheet','presentation','event','notebook','planner','whiteboard','contact','maildraft','media','mediacollection','gamesave','devproject','world','journal','study','budget','capsule','marketitem'));
create table public.boron_game_rooms(id uuid primary key default gen_random_uuid(),player_x uuid not null references public.boron_members(user_id) on delete cascade,player_o uuid not null references public.boron_members(user_id) on delete cascade,board text not null default '.........' check(board ~ '^[.XO]{9}$'),status text not null default 'waiting' check(status in ('waiting','playing','declined','X','O','draw')),updated_at timestamptz not null default now(),check(player_x<>player_o));
alter table public.boron_game_rooms enable row level security;
revoke all on public.boron_game_rooms from public,anon,authenticated;
grant select on public.boron_game_rooms to authenticated;
grant insert(player_x,player_o),update(board,status) on public.boron_game_rooms to authenticated;
create policy game_room_read on public.boron_game_rooms for select to authenticated using(auth.uid() in (player_x,player_o) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy game_room_invite on public.boron_game_rooms for insert to authenticated with check(player_x=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)) and exists(select 1 from public.boron_chat_profiles p where p.user_id=player_x and p.discoverable) and exists(select 1 from public.boron_chat_profiles p where p.user_id=player_o and p.discoverable));
create policy game_room_update on public.boron_game_rooms for update to authenticated using(auth.uid() in (player_x,player_o) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))) with check(auth.uid() in (player_x,player_o) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create index boron_games_x on public.boron_game_rooms(player_x,updated_at desc);
create index boron_games_o on public.boron_game_rooms(player_o,updated_at desc);
create function public.boron_game_validate() returns trigger language plpgsql security invoker set search_path='' as $$
declare mark text; actor uuid; changes integer:=0; i integer; winline text;
begin
 if new.player_x<>old.player_x or new.player_o<>old.player_o or new.id<>old.id then raise exception 'Immutable room'; end if;
 if old.status='waiting' then
  if auth.uid()<>old.player_o or new.board<>old.board or new.status not in ('playing','declined') then raise exception 'Only invited player may accept or decline'; end if;
 elsif old.status='playing' then
  mark:=case when length(replace(old.board,'X',''))=length(replace(old.board,'O','')) then 'X' else 'O' end;
  actor:=case when mark='X' then old.player_x else old.player_o end;
  if auth.uid()<>actor then raise exception 'Not your turn'; end if;
  for i in 1..9 loop
   if substr(new.board,i,1)<>substr(old.board,i,1) then
    if substr(old.board,i,1)<>'.' or substr(new.board,i,1)<>mark then raise exception 'Invalid move'; end if;
    changes:=changes+1;
   end if;
  end loop;
  if changes<>1 then raise exception 'Exactly one empty cell required'; end if;
  new.status:='playing';
  foreach winline in array array['123','456','789','147','258','369','159','357'] loop
   if substr(new.board,substr(winline,1,1)::int,1)=mark and substr(new.board,substr(winline,2,1)::int,1)=mark and substr(new.board,substr(winline,3,1)::int,1)=mark then new.status:=mark;exit;end if;
  end loop;
  if new.status='playing' and position('.' in new.board)=0 then new.status:='draw';end if;
 else raise exception 'Game finished';end if;
 new.updated_at:=now();return new;
end; $$;
create trigger boron_game_move before update on public.boron_game_rooms for each row execute function public.boron_game_validate();
revoke all on function public.boron_game_validate() from public,anon,authenticated;
