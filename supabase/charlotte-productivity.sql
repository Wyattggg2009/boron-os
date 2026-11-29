-- Charlotte expands the permitted workspace record types without modifying existing rows or policies.
alter table public.boron_items drop constraint boron_items_kind_check,
add constraint boron_items_kind_check check (kind in ('settings','note','file','task','layout','document','spreadsheet','presentation','event','notebook','planner','whiteboard'));
