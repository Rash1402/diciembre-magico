-- Optional server-side release gate. Public content only; add authentication before private content.
create table if not exists public.advent_gifts(day integer primary key check(day between 1 and 24), message text not null);
alter table public.advent_gifts enable row level security;
revoke all on public.advent_gifts from anon, authenticated;
create or replace function public.advent_gift(requested_day integer) returns text language plpgsql security definer set search_path = '' as $$
declare result text; begin
if requested_day not between 1 and 24 or (now() at time zone 'America/Mexico_City')::date < make_date(2026,12,requested_day) then return null; end if;
select message into result from public.advent_gifts where day=requested_day; return result; end; $$;
revoke all on function public.advent_gift(integer) from public;
grant execute on function public.advent_gift(integer) to anon, authenticated;
