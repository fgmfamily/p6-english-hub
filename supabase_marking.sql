-- Run ONCE in Supabase > SQL Editor. Counts AI-marking uses per day (cost control).
create table if not exists public.writing_usage (
  day date not null default current_date,
  who text not null,
  n int not null default 0,
  primary key (day, who)
);
alter table public.writing_usage enable row level security;
-- no policies on purpose: nobody can read or write it from the app; only the Edge Function (service role) can.

create or replace function public.wr_use(who text, lim int) returns boolean
language plpgsql security definer set search_path = public as $$
declare k int;
begin
  insert into public.writing_usage(day, who, n) values (current_date, who, 1)
  on conflict (day, who) do update set n = writing_usage.n + 1
    where writing_usage.n < lim
  returning n into k;
  return k is not null;
end $$;
revoke all on function public.wr_use(text, int) from public, anon, authenticated;
grant execute on function public.wr_use(text, int) to service_role;
