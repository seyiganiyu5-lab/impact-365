-- =============================================================================
-- IMPACT-365 — "Mes demandes" shows who offered help.
-- Members cannot read other members' profiles, so the app could not show
-- the helper's name. This view gives the name, and only for offers on the
-- signed-in member's own requests.
-- =============================================================================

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
