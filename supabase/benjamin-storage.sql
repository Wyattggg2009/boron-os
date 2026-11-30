-- Benjamin: dedicated private binary storage. Existing workspace records are unchanged.
insert into storage.buckets(id,name,public,file_size_limit)
values ('boron-files','boron-files',false,20971520);
create policy boron_files_read on storage.objects for select to authenticated
using (bucket_id='boron-files' and (storage.foldername(name))[1]=(select auth.uid())::text and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy boron_files_insert on storage.objects for insert to authenticated
with check (bucket_id='boron-files' and (storage.foldername(name))[1]=(select auth.uid())::text and array_length(storage.foldername(name),1)=1 and storage.filename(name) ~ '^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$' and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
create policy boron_files_delete on storage.objects for delete to authenticated
using (bucket_id='boron-files' and (storage.foldername(name))[1]=(select auth.uid())::text and exists(select 1 from public.boron_members m cross join public.boron_state s where m.user_id=(select auth.uid()) and (m.role='owner' or not s.locked)));
