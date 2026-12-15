-- Private messages: a member writing in a closed conversation reopens it, so
-- leaders see it again under "Ouvertes"; the dashboard counts conversations
-- waiting for a leader's reply, not every open one. Safe to run more than once.
create or replace function public.on_message_insert()
returns trigger
language plpgsql security definer set search_path = public
as $$
begin
  new.is_from_staff := exists (
    select 1 from public.conversations c
    where c.id = new.conversation_id and c.user_id <> new.sender_id
  ) and public.is_staff();
  update public.conversations
     set last_message_at = now(),
         status = case when new.is_from_staff then status else 'open' end
   where id = new.conversation_id;
  return new;
end;
$$;

create or replace function public.admin_dashboard()
returns json
language plpgsql stable security definer set search_path = public
as $$
begin
  if not public.is_staff() then
    raise exception 'forbidden';
  end if;
  return json_build_object(
    'members',              (select count(*) from public.profiles),
    -- Open conversations whose latest message is the member's.
    'open_conversations',   (select count(*) from public.conversations c
                              where c.status = 'open'
                                and not (select m.is_from_staff from public.messages m
                                          where m.conversation_id = c.id
                                          order by m.created_at desc limit 1)),
    'open_help_requests',   (select count(*) from public.help_requests where status <> 'resolved'),
    'prayers_this_week',    (select count(*) from public.prayer_requests where created_at >= now() - interval '7 days'),
    'devotions_scheduled',  (select count(*) from public.devotions where is_published and day_number is not null),
    'completions_today',    (select count(*) from public.devotion_completions where completed_at::date = current_date)
  );
end;
$$;

-- Members may write in their own conversation even when it is closed (it
-- reopens); before, the app showed only "Une erreur est survenue".
drop policy if exists "messages: participants send" on public.messages;
create policy "messages: participants send"
  on public.messages for insert
  with check (
    sender_id = auth.uid()
    and (
      public.is_staff()
      or exists (select 1 from public.conversations c
                 where c.id = conversation_id and c.user_id = auth.uid())
    )
  );
