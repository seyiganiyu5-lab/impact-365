-- Who can see and change what. Run by supabase/tests/run.sh after all
-- migrations, on an empty database. Any failed check stops with an error.
\set ON_ERROR_STOP 1

-- People: member A, member B, pastor P.
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test'),
  ('00000000-0000-0000-0000-00000000000b', 'b@test'),
  ('00000000-0000-0000-0000-0000000000ff', 'p@test');
update public.profiles set role = 'pastor' where id = '00000000-0000-0000-0000-0000000000ff';

-- B's private things, written as B.
set role authenticated;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000b';
insert into public.journal_entries (user_id, god_shows) values (auth.uid(), 'secret');
insert into public.prayer_requests (user_id, title) values (auth.uid(), 'private prayer');
insert into public.conversations (id, user_id, subject)
  values ('00000000-0000-0000-0000-0000000000c1', auth.uid(), 'private');
insert into public.messages (conversation_id, sender_id, body)
  values ('00000000-0000-0000-0000-0000000000c1', auth.uid(), 'hello pastor');
insert into public.help_requests (id, user_id, category, description, leaders_only)
  values ('00000000-0000-0000-0000-0000000000d1', auth.uid(), 'health', 'leaders only', true),
         ('00000000-0000-0000-0000-0000000000d2', auth.uid(), 'prayer', 'public need', false);

-- A cannot see any of it.
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000a';
do $$ begin
  assert (select count(*) from public.journal_entries) = 0, 'A reads B''s journal';
  assert (select count(*) from public.prayer_requests) = 0, 'A reads B''s private prayer';
  assert (select count(*) from public.conversations) = 0, 'A reads B''s conversation';
  assert (select count(*) from public.messages) = 0, 'A reads B''s messages';
  assert (select count(*) from public.help_requests) = 0, 'A reads B''s help requests';
  assert (select count(*) from public.profiles) = 1, 'A reads other profiles';
  assert (select count(*) from public.community_needs) = 1, 'leaders-only need on the community board';
  assert not exists (select 1 from public.community_needs where description = 'leaders only'),
    'leaders-only need visible to members';
end $$;

-- A cannot write into B's conversation, make themself staff, or post a
-- message as a leader.
do $$ begin
  begin
    insert into public.messages (conversation_id, sender_id, body)
      values ('00000000-0000-0000-0000-0000000000c1', auth.uid(), 'intrusion');
    raise exception 'A wrote into B''s conversation';
  exception when insufficient_privilege then null;
  end;
  begin
    update public.profiles set role = 'admin' where id = auth.uid();
    raise exception 'A made themself admin';
  exception when raise_exception then
    if sqlerrm = 'A made themself admin' then raise; end if;
  end;
  assert (select role from public.profiles where id = auth.uid()) = 'member', 'role changed';
end $$;

-- A offers help on B's public need; B sees A's name, only on B's own offers.
insert into public.help_offers (request_id, helper_id, message)
  values ('00000000-0000-0000-0000-0000000000d2', auth.uid(), 'I can help');
update public.profiles set full_name = 'Alice' where id = auth.uid();
do $$ begin
  assert (select count(*) from public.my_help_offers) = 0, 'A sees offers on requests that are not hers';
  begin
    insert into public.help_offers (request_id, helper_id, message)
      values ('00000000-0000-0000-0000-0000000000d1', auth.uid(), 'sneaky');
    raise exception 'A offered help on a leaders-only request';
  exception when insufficient_privilege then null;
  end;
end $$;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000b';
do $$ begin
  assert (select helper_name from public.my_help_offers) = 'Alice', 'B does not see the helper''s name';
end $$;

-- Phones and the alert queue are hidden from members.
do $$ begin
  perform public.register_push_device(repeat('t', 40), 'android', 'fr');
  assert (select count(*) from public.push_devices) = 0, 'members read push_devices';
  assert (select count(*) from public.push_outbox) = 0, 'members read the alert queue';
end $$;

-- The pastor sees B's conversation and the leaders-only need; journals stay private.
set request.jwt.claim.sub = '00000000-0000-0000-0000-0000000000ff';
do $$ begin
  assert (select count(*) from public.conversations) = 1, 'pastor cannot read conversations';
  assert (select count(*) from public.help_requests) = 2, 'pastor cannot read help requests';
  assert (select count(*) from public.journal_entries) = 0, 'pastor reads a member''s journal';
end $$;

-- The pastor answers B's request and replies to B's message: B gets alerts.
update public.help_requests set staff_note = 'On prie pour toi'
  where id = '00000000-0000-0000-0000-0000000000d1';
insert into public.messages (conversation_id, sender_id, body)
  values ('00000000-0000-0000-0000-0000000000c1', auth.uid(), 'Je suis là');
reset role;
do $$ begin
  assert exists (select 1 from public.push_outbox where kind = 'sos_note'
                 and payload->>'user_id' = '00000000-0000-0000-0000-00000000000b'), 'no alert for the SOS answer';
  assert exists (select 1 from public.push_outbox where kind = 'message_to_member'), 'no alert for the pastor''s reply';
end $$;
-- The pastor closes B's conversation; B writes again and it reopens.
update public.conversations set status = 'closed' where id = '00000000-0000-0000-0000-0000000000c1';
set role authenticated;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000b';
insert into public.messages (conversation_id, sender_id, body)
  values ('00000000-0000-0000-0000-0000000000c1', auth.uid(), 'encore moi');
reset role;
do $$ begin
  assert (select status from public.conversations where id = '00000000-0000-0000-0000-0000000000c1') = 'open',
    'a member''s message did not reopen the conversation';
end $$;
set request.jwt.claim.sub = '00000000-0000-0000-0000-0000000000ff';
set role authenticated;

-- Signed-out visitors see nothing and write nothing.
reset role;
set role anon;
set request.jwt.claim.sub = '';
do $$ begin
  assert (select count(*) from public.community_prayers) = 0, 'anon reads the prayer wall';
  assert (select count(*) from public.community_needs) = 0, 'anon reads the needs board';
  begin
    insert into public.prayer_requests (user_id, title) values (gen_random_uuid(), 'x');
    raise exception 'anon wrote a prayer';
  exception when insufficient_privilege then null;
  end;
end $$;
reset role;

-- Journey days: A signed up 100 days ago, so A reads days 1-100 only, and the
-- Midi alert for day 100 goes to A alone.
update public.profiles set created_at = now() - interval '99 days'
  where id = '00000000-0000-0000-0000-00000000000a';
insert into public.devotions (day_number, slot, is_published) values
  (100, 'afternoon', true), (101, 'afternoon', true);
set role authenticated;
set request.jwt.claim.sub = '00000000-0000-0000-0000-00000000000a';
do $$ begin
  assert public.my_journey_day() = 100, 'A''s journey day is not 100';
  assert (select array_agg(day_number) from public.devotions) = array[100],
    'A does not read exactly their own day';
end $$;
reset role;
select public.push_devotion_slot('afternoon');
select public.push_devotion_slot('afternoon');  -- the same alert is not queued twice
do $$ begin
  assert (select count(*) from public.push_outbox where kind = 'devotion') = 1, 'devotion alert count';
  assert (select payload->'user_ids' from public.push_outbox where kind = 'devotion')
    = '["00000000-0000-0000-0000-00000000000a"]'::jsonb, 'devotion alert recipients';
end $$;

\echo 'All database rule checks passed'
