-- Devotions follow each member's own journey: "Jour 1" is the day the member
-- created their account, so devotions are stored by day number (1 = first
-- day of Year 1, 367 = first day of Year 2, ...), not by calendar date.
-- Safe to run more than once.

alter table public.devotions add column if not exists day_number int;
alter table public.devotions alter column devotion_date drop not null;

do $$ begin
  alter table public.devotions
    add constraint devotions_day_number_range check (day_number between 1 and 1464);
exception when duplicate_object then null; end $$;

do $$ begin
  alter table public.devotions
    add constraint devotions_day_number_slot_key unique (day_number, slot);
exception when duplicate_object or duplicate_table then null; end $$;

do $$ begin
  alter table public.devotions
    add constraint devotions_has_day check (day_number is not null or devotion_date is not null);
exception when duplicate_object then null; end $$;

-- A devotion can be a verse only (the Midi verse): the 3 steps are optional.
alter table public.devotion_translations alter column god_says     drop not null;
alter table public.devotion_translations alter column i_understand drop not null;
alter table public.devotion_translations alter column i_do         drop not null;

-- The signed-in member's journey day (1 on the day they signed up).
-- Same rule as days_since_join in my_stats.
create or replace function public.my_journey_day()
returns int
language sql stable security definer set search_path = public
as $$
  select (current_date - created_at::date) + 1 from public.profiles where id = auth.uid();
$$;

revoke execute on function public.my_journey_day() from public, anon;
grant execute on function public.my_journey_day() to authenticated;

-- Members read published devotions up to their own day; staff read all.
drop policy if exists "devotions: members read published, staff read all" on public.devotions;
create policy "devotions: members read published, staff read all"
  on public.devotions for select
  using (
    (is_published and (devotion_date <= current_date or day_number <= public.my_journey_day()))
    or public.is_staff()
  );

-- Devotion alerts at 6:00, 12:00 and 19:00: each member gets the alert for
-- the devotion of their own day, if there is one. One alert line per
-- devotion per day, listing who gets it.
create or replace function public.push_devotion_slot(p_slot public.devotion_slot)
returns void
language plpgsql security definer set search_path = public
as $$
declare
  r record;
  today date := (now() at time zone 'Africa/Abidjan')::date;
begin
  for r in
    select d.id, jsonb_agg(p.id) as users
      from public.devotions d
      join public.profiles p
        on d.day_number = (today - (p.created_at at time zone 'Africa/Abidjan')::date) + 1
     where d.slot = p_slot and d.is_published and p.notify_devotions
     group by d.id
  loop
    if not exists (select 1 from public.push_outbox
                    where kind = 'devotion' and ref_id = r.id
                      and created_at >= today::timestamp at time zone 'Africa/Abidjan') then
      perform public.push_enqueue('devotion', r.id,
        jsonb_build_object('slot', p_slot, 'user_ids', r.users));
    end if;
  end loop;
end;
$$;

revoke execute on function public.push_devotion_slot(public.devotion_slot) from public, anon, authenticated;
