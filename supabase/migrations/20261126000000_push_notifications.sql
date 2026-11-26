-- =============================================================================
-- IMPACT-365 — push notifications (phone alerts)
--
-- How it works:
--   1. The app saves its phone's Firebase token in push_devices.
--   2. When something happens (a reply in Messages, a new SOS, an offer of
--      help, an announcement, the devotion of the moment), a trigger or a
--      scheduled job adds a line to push_outbox.
--   3. It then "knocks" on the `push` Edge Function, which reads the outbox,
--      picks the phones to alert (respecting each member's choices) and
--      sends the alerts through Firebase Cloud Messaging.
--
-- The knock carries no secret and no content: the function only ever sends
-- what is waiting in the outbox, which only the database can fill.
-- Alert texts never contain the content of private messages or SOS requests.
--
-- One-time setup after running this file: see supabase/PUSH_SETUP.md.
-- =============================================================================

create extension if not exists pg_net;
create extension if not exists pg_cron;

-- -----------------------------------------------------------------------------
-- Each member's choices (Profil → Notifications). All on by default.
-- -----------------------------------------------------------------------------
alter table public.profiles
  add column if not exists notify_devotions     boolean not null default true,
  add column if not exists notify_announcements boolean not null default true,
  add column if not exists notify_messages      boolean not null default true,
  add column if not exists notify_sos           boolean not null default true;

-- -----------------------------------------------------------------------------
-- Phones that can receive alerts. A token belongs to one phone; if someone
-- else signs in on that phone, the token moves to them.
-- -----------------------------------------------------------------------------
create table if not exists public.push_devices (
  token      text primary key check (char_length(token) between 20 and 4096),
  user_id    uuid not null references public.profiles (id) on delete cascade,
  platform   text not null default 'android' check (platform in ('android', 'ios')),
  lang       public.app_language not null default 'fr',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists push_devices_user_idx on public.push_devices (user_id);

-- Only the functions below touch this table; no direct access from the app.
alter table public.push_devices enable row level security;

create or replace function public.register_push_device(
  p_token text, p_platform text default 'android', p_lang text default 'fr'
)
returns void
language plpgsql security definer set search_path = public
as $$
declare
  uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'not_signed_in';
  end if;
  -- At most 10 phones per member (old ones are dropped first).
  delete from public.push_devices
  where user_id = uid and token <> p_token
    and token not in (
      select token from public.push_devices
      where user_id = uid and token <> p_token
      order by updated_at desc limit 9
    );
  insert into public.push_devices (token, user_id, platform, lang)
  values (
    p_token, uid,
    case when p_platform = 'ios' then 'ios' else 'android' end,
    case when p_lang in ('fr', 'en', 'yo') then p_lang::public.app_language
         else 'fr' end
  )
  on conflict (token) do update
    set user_id = excluded.user_id,
        platform = excluded.platform,
        lang = excluded.lang,
        updated_at = now();
end;
$$;

-- Called by the app just before signing out: this phone stops receiving
-- the member's alerts.
create or replace function public.unregister_push_device(p_token text)
returns void
language sql security definer set search_path = public
as $$
  delete from public.push_devices where token = p_token and user_id = auth.uid();
$$;

revoke execute on function public.register_push_device(text, text, text) from public, anon;
revoke execute on function public.unregister_push_device(text) from public, anon;
grant execute on function public.register_push_device(text, text, text) to authenticated;
grant execute on function public.unregister_push_device(text) to authenticated;

-- -----------------------------------------------------------------------------
-- Settings: where the `push` function lives. Filled once (see PUSH_SETUP.md).
-- -----------------------------------------------------------------------------
create table if not exists public.push_settings (
  id           boolean primary key default true check (id),
  function_url text
);
insert into public.push_settings (id) values (true) on conflict do nothing;
alter table public.push_settings enable row level security;  -- no policies: hidden

-- -----------------------------------------------------------------------------
-- Outbox: alerts waiting to be sent.
-- kind: message_to_member | message_to_staff | sos_new | sos_offer |
--       announcement | devotion
-- -----------------------------------------------------------------------------
create table if not exists public.push_outbox (
  id         bigint generated always as identity primary key,
  kind       text not null,
  ref_id     uuid,          -- the message / request / announcement / devotion
  payload    jsonb not null default '{}',
  attempts   int  not null default 0,
  claimed_at timestamptz,
  sent_at    timestamptz,
  error      text,
  created_at timestamptz not null default now()
);

create index if not exists push_outbox_pending_idx
  on public.push_outbox (id) where sent_at is null;

alter table public.push_outbox enable row level security;  -- no policies: hidden

-- Knock on the `push` function (asynchronous: never slows anything down,
-- and never blocks the action that caused it).
create or replace function public.push_kick()
returns void
language plpgsql security definer set search_path = public
as $$
declare
  url text;
begin
  select function_url into url from public.push_settings where id;
  if url is null or url = '' then
    return;  -- not set up yet: alerts wait in the outbox
  end if;
  perform net.http_post(
    url := url,
    body := '{}'::jsonb,
    headers := '{"Content-Type": "application/json"}'::jsonb,
    timeout_milliseconds := 5000
  );
exception when others then
  raise warning 'push_kick failed: %', sqlerrm;
end;
$$;

create or replace function public.push_enqueue(p_kind text, p_ref uuid, p_payload jsonb default '{}')
returns void
language plpgsql security definer set search_path = public
as $$
begin
  insert into public.push_outbox (kind, ref_id, payload) values (p_kind, p_ref, p_payload);
  perform public.push_kick();
exception when others then
  raise warning 'push_enqueue failed: %', sqlerrm;
end;
$$;

revoke execute on function public.push_kick() from public, anon, authenticated;
revoke execute on function public.push_enqueue(text, uuid, jsonb) from public, anon, authenticated;

-- The `push` function takes a batch of waiting alerts (service role only).
create or replace function public.push_claim(p_limit int default 50)
returns setof public.push_outbox
language sql security definer set search_path = public
as $$
  update public.push_outbox o
     set claimed_at = now(), attempts = o.attempts + 1
   where o.id in (
     select id from public.push_outbox
      where sent_at is null
        and attempts < 5
        and (claimed_at is null or claimed_at < now() - interval '2 minutes')
      order by id
      limit p_limit
      for update skip locked
   )
  returning o.*;
$$;

create or replace function public.push_done(p_id bigint, p_error text default null)
returns void
language sql security definer set search_path = public
as $$
  update public.push_outbox
     set sent_at = case when p_error is null then now() else sent_at end,
         claimed_at = case when p_error is null then claimed_at else null end,
         error = p_error
   where id = p_id;
$$;

revoke execute on function public.push_claim(int) from public, anon, authenticated;
revoke execute on function public.push_done(bigint, text) from public, anon, authenticated;
grant execute on function public.push_claim(int) to service_role;
grant execute on function public.push_done(bigint, text) to service_role;

-- -----------------------------------------------------------------------------
-- Triggers: what causes an alert
-- -----------------------------------------------------------------------------

-- Messages: a leader's reply alerts the member; a member's message alerts
-- the leader in charge (or all leaders if nobody is in charge yet).
create or replace function public.push_on_message()
returns trigger
language plpgsql security definer set search_path = public
as $$
begin
  perform public.push_enqueue(
    case when new.is_from_staff then 'message_to_member' else 'message_to_staff' end,
    new.id,
    jsonb_build_object('conversation_id', new.conversation_id, 'sender_id', new.sender_id)
  );
  return null;
end;
$$;

drop trigger if exists push_messages on public.messages;
create trigger push_messages
  after insert on public.messages
  for each row execute function public.push_on_message();

-- A new SOS alerts the leaders.
create or replace function public.push_on_help_request()
returns trigger
language plpgsql security definer set search_path = public
as $$
begin
  perform public.push_enqueue(
    'sos_new', new.id,
    jsonb_build_object('category', new.category, 'user_id', new.user_id)
  );
  return null;
end;
$$;

drop trigger if exists push_help_requests on public.help_requests;
create trigger push_help_requests
  after insert on public.help_requests
  for each row execute function public.push_on_help_request();

-- An offer of help alerts the person who asked.
create or replace function public.push_on_help_offer()
returns trigger
language plpgsql security definer set search_path = public
as $$
begin
  perform public.push_enqueue(
    'sos_offer', new.request_id,
    jsonb_build_object('helper_id', new.helper_id)
  );
  return null;
end;
$$;

drop trigger if exists push_help_offers on public.help_offers;
create trigger push_help_offers
  after insert on public.help_offers
  for each row execute function public.push_on_help_offer();

-- An announcement alerts everyone when it is published (once).
create or replace function public.push_on_announcement()
returns trigger
language plpgsql security definer set search_path = public
as $$
begin
  if new.is_published
     and (tg_op = 'INSERT' or not old.is_published)
     and not exists (select 1 from public.push_outbox
                     where kind = 'announcement' and ref_id = new.id) then
    perform public.push_enqueue('announcement', new.id);
  end if;
  return null;
end;
$$;

drop trigger if exists push_announcements on public.announcements;
create trigger push_announcements
  after insert or update of is_published on public.announcements
  for each row execute function public.push_on_announcement();

-- -----------------------------------------------------------------------------
-- Devotions: at the start of each slot (Abidjan time = UTC), if that slot's
-- devotion for today is published, everyone who wants it is alerted.
-- -----------------------------------------------------------------------------
create or replace function public.push_devotion_slot(p_slot public.devotion_slot)
returns void
language plpgsql security definer set search_path = public
as $$
declare
  d_id uuid;
begin
  select id into d_id from public.devotions
   where devotion_date = (now() at time zone 'Africa/Abidjan')::date
     and slot = p_slot and is_published;
  if d_id is not null
     and not exists (select 1 from public.push_outbox
                     where kind = 'devotion' and ref_id = d_id) then
    perform public.push_enqueue('devotion', d_id, jsonb_build_object('slot', p_slot));
  end if;
end;
$$;

revoke execute on function public.push_devotion_slot(public.devotion_slot) from public, anon, authenticated;

-- Remove earlier versions of the jobs, then schedule them.
do $$
begin
  perform cron.unschedule(jobname) from cron.job
   where jobname in ('push-devotion-morning', 'push-devotion-afternoon',
                     'push-devotion-night', 'push-retry', 'push-cleanup');
end;
$$;

select cron.schedule('push-devotion-morning',   '0 6 * * *',  $$select public.push_devotion_slot('morning')$$);
select cron.schedule('push-devotion-afternoon', '0 12 * * *', $$select public.push_devotion_slot('afternoon')$$);
select cron.schedule('push-devotion-night',     '0 19 * * *', $$select public.push_devotion_slot('night')$$);

-- Every 5 minutes: retry alerts that could not be sent (Firebase down...).
select cron.schedule('push-retry', '*/5 * * * *', $$
  select public.push_kick()
  where exists (select 1 from public.push_outbox
                where sent_at is null and attempts < 5
                  and created_at > now() - interval '1 day')
$$);

-- Every night: forget alerts older than 30 days.
select cron.schedule('push-cleanup', '30 3 * * *', $$
  delete from public.push_outbox where created_at < now() - interval '30 days'
$$);
