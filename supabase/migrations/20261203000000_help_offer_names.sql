-- =============================================================================
-- IMPACT-365 — "Mes demandes" shows who offered help.
-- Members cannot read other members' profiles, so the app could not show
-- the helper's name. This view gives the name, and only for offers on the
-- signed-in member's own requests.
--
-- Also creates the help_offers table (with its rules) on databases where an
-- earlier script stopped before it. Safe to run several times.
-- =============================================================================

-- Offers of help on a Holy SOS request.
create table if not exists public.help_offers (
  id          uuid primary key default gen_random_uuid(),
  request_id  uuid not null references public.help_requests (id) on delete cascade,
  helper_id   uuid not null references public.profiles (id) on delete cascade,
  message     text not null check (char_length(message) <= 500),
  created_at  timestamptz not null default now()
);

alter table public.help_offers enable row level security;
revoke insert, update, delete on public.help_offers from anon;

-- Offers only on needs that are on the public board (not leaders-only,
-- not resolved, not your own).
create or replace function public.can_offer_help(p_request_id uuid)
returns boolean
language sql stable security definer set search_path = public
as $$
  select exists (
    select 1 from public.help_requests r
    where r.id = p_request_id
      and not r.leaders_only
      and r.status <> 'resolved'
      and r.user_id <> auth.uid()
  );
$$;

drop policy if exists "help_offers: helper writes own" on public.help_offers;
create policy "help_offers: helper writes own"
  on public.help_offers for insert
  with check (helper_id = auth.uid() and public.can_offer_help(request_id));

drop policy if exists "help_offers: helper, requester and staff read" on public.help_offers;
create policy "help_offers: helper, requester and staff read"
  on public.help_offers for select
  using (
    helper_id = auth.uid()
    or public.is_staff()
    or exists (select 1 from public.help_requests r where r.id = request_id and r.user_id = auth.uid())
  );

create index if not exists help_offers_helper_created_idx on public.help_offers (helper_id, created_at);

-- Rate limit (10 offers per hour) and phone alert to the person who asked,
-- when those scripts have been run.
do $$
begin
  if to_regprocedure('public.enforce_rate_limit()') is not null then
    drop trigger if exists rl_help_offers_hour on public.help_offers;
    create trigger rl_help_offers_hour before insert on public.help_offers
      for each row execute function public.enforce_rate_limit('helper_id', '10', '1 hour');
  end if;
  if to_regprocedure('public.push_on_help_offer()') is not null then
    drop trigger if exists push_help_offers on public.help_offers;
    create trigger push_help_offers after insert on public.help_offers
      for each row execute function public.push_on_help_offer();
  end if;
end $$;

-- Public board of needs (identity hidden when anonymous; leaders_only
-- never shown). Same as the first script; recreated here because it needs
-- help_offers.
create or replace view public.community_needs
with (security_invoker = false) as
select
  r.id,
  r.category,
  r.description,
  r.status,
  r.created_at,
  case when r.is_anonymous then null else p.full_name end as author_name,
  (r.user_id = auth.uid()) as is_mine,
  (select count(*) from public.help_offers o where o.request_id = r.id) as offer_count
from public.help_requests r
join public.profiles p on p.id = r.user_id
where not r.leaders_only and r.status <> 'resolved' and auth.uid() is not null;

grant select on public.community_needs to authenticated;

-- The helper's name, only on the member's own requests.
create or replace view public.my_help_offers
with (security_invoker = false) as
select
  o.id,
  o.request_id,
  o.message,
  o.created_at,
  p.full_name as helper_name
from public.help_offers o
join public.help_requests r on r.id = o.request_id
join public.profiles p on p.id = o.helper_id
where r.user_id = auth.uid();

revoke all on public.my_help_offers from public, anon;
grant select on public.my_help_offers to authenticated;
