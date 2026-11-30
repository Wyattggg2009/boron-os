-- Evelyn: private, browser-driven job queue; no cron, external execution or paid infrastructure.
create table public.boron_hosts (
 user_id uuid primary key references public.boron_members(user_id) on delete cascade,
 host_id uuid not null, label text not null check(char_length(label) between 1 and 80),
 active boolean not null default true, heartbeat timestamptz not null default now()
);
create table public.boron_jobs (
 user_id uuid not null references public.boron_members(user_id) on delete cascade,
 id uuid not null default gen_random_uuid(),
 action text not null check(action in ('notice','health','task','maildraft')),
 title text not null check(char_length(btrim(title)) between 1 and 200),
 body text not null default '' check(char_length(body)<=10000),
 recipient text not null default '' check(char_length(recipient)<=254),
 due_at timestamptz not null default now(),
 repeat_minutes integer not null default 0 check(repeat_minutes=0 or (repeat_minutes between 5 and 10080 and action in ('notice','health'))),
 status text not null default 'queued' check(status in ('queued','done','failed','cancelled')),
 runs integer not null default 0 check(runs>=0),
 last_run timestamptz, last_result text not null default '',
 primary key(user_id,id)
);
create index boron_jobs_due on public.boron_jobs(user_id,due_at,id) where status='queued';
create table public.boron_job_runs (
 user_id uuid not null references public.boron_members(user_id) on delete cascade,
 id uuid not null default gen_random_uuid(), job_id uuid not null,
 action text not null check(action in ('notice','health','task','maildraft')),
 outcome text not null check(outcome in ('done','failed')),
 ran_at timestamptz not null default now(),
 detail text not null check(char_length(detail)<=500),
 primary key(user_id,id),
 foreign key(user_id,job_id) references public.boron_jobs(user_id,id) on delete cascade
);
create index boron_job_runs_time on public.boron_job_runs(user_id,ran_at desc);
alter table public.boron_hosts enable row level security;
alter table public.boron_jobs enable row level security;
alter table public.boron_job_runs enable row level security;
revoke all on public.boron_hosts,public.boron_jobs,public.boron_job_runs from public,anon,authenticated;
grant select,insert,update on public.boron_hosts,public.boron_jobs to authenticated;
grant select,insert on public.boron_job_runs to authenticated;
create policy own_host on public.boron_hosts for all to authenticated using(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))) with check(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy own_jobs on public.boron_jobs for all to authenticated using(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))) with check(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy own_runs on public.boron_job_runs for all to authenticated using(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked))) with check(user_id=(select auth.uid()) and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));

create function public.boron_host_start(p_host uuid,p_label text) returns boolean
language plpgsql security invoker set search_path='' as $$
declare n integer;
begin
 if auth.uid() is null then return false; end if;
 insert into public.boron_hosts(user_id,host_id,label,active,heartbeat)
 values(auth.uid(),p_host,p_label,true,now())
 on conflict(user_id) do update set host_id=excluded.host_id,label=excluded.label,active=true,heartbeat=now()
 where not boron_hosts.active or boron_hosts.heartbeat<now()-interval '90 seconds' or boron_hosts.host_id=p_host;
 get diagnostics n=row_count;
 return n=1;
end $$;
create function public.boron_host_tick(p_host uuid) returns jsonb
language plpgsql security invoker set search_path='' as $$
declare j public.boron_jobs%rowtype; n integer; outcome text:='done'; detail text; run_time timestamptz:=now(); target_kind text;
begin
 if auth.uid() is null then return jsonb_build_object('active',false); end if;
 -- Row lock serializes worker ticks and remote stop; a replaced host cannot execute jobs.
 update public.boron_hosts set heartbeat=run_time where user_id=auth.uid() and host_id=p_host and active;
 get diagnostics n=row_count;
 if n<>1 then return jsonb_build_object('active',false); end if;
 select * into j from public.boron_jobs where user_id=auth.uid() and status='queued' and due_at<=run_time order by due_at,id limit 1 for update skip locked;
 if not found then return jsonb_build_object('active',true,'job',null); end if;
 begin
  if j.action='task' then
   insert into public.boron_items(user_id,kind,item_id,title,data) values(auth.uid(),'task',j.id,j.title,jsonb_build_object('done',false)) on conflict(user_id,kind,item_id) do nothing;
   detail:='Private task prepared';
  elsif j.action='maildraft' then
   insert into public.boron_items(user_id,kind,item_id,title,data) values(auth.uid(),'maildraft',j.id,j.title,jsonb_build_object('to',j.recipient,'subject',j.title,'body',j.body)) on conflict(user_id,kind,item_id) do nothing;
   detail:='Email draft prepared; not sent';
  elsif j.action='notice' then detail:='Notice generated for connected host';
  else detail:='Authenticated database check succeeded'; end if;
 exception when others then
   outcome:='failed'; detail:='Job failed; review and retry explicitly';
 end;
 update public.boron_jobs set status=case when outcome='failed' then 'failed' when j.repeat_minutes>0 then 'queued' else 'done' end,
 due_at=case when outcome='done' and j.repeat_minutes>0 then run_time+make_interval(mins=>j.repeat_minutes) else due_at end,
 runs=runs+1,last_run=run_time,last_result=detail where user_id=auth.uid() and id=j.id;
 insert into public.boron_job_runs(user_id,job_id,action,outcome,detail) values(auth.uid(),j.id,j.action,outcome,detail);
 return jsonb_build_object('active',true,'job',jsonb_build_object('id',j.id,'action',j.action,'title',j.title,'outcome',outcome,'detail',detail));
end $$;
revoke all on function public.boron_host_start(uuid,text),public.boron_host_tick(uuid) from public,anon,authenticated;
grant execute on function public.boron_host_start(uuid,text),public.boron_host_tick(uuid) to authenticated;
