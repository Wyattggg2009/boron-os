-- Felix: add private media catalog and collection records, preserving all existing kinds.
alter table public.boron_items drop constraint boron_items_kind_check,
add constraint boron_items_kind_check check (kind in ('settings','note','file','task','layout','document','spreadsheet','presentation','event','notebook','planner','whiteboard','contact','maildraft','media','mediacollection'));
