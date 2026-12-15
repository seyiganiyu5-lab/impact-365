-- A leader's answer on a Holy SOS request ("Note visible par le membre")
-- alerts the member who asked. Safe to run more than once.
create or replace function public.push_on_sos_note()
returns trigger
language plpgsql security definer set search_path = public
as $$
begin
  perform public.push_enqueue('sos_note', new.id, jsonb_build_object('user_id', new.user_id));
  return null;
end;
$$;

revoke execute on function public.push_on_sos_note() from public, anon, authenticated;

drop trigger if exists push_sos_note on public.help_requests;
create trigger push_sos_note
  after update of staff_note on public.help_requests
  for each row
  when (new.staff_note is not null and new.staff_note is distinct from old.staff_note)
  execute function public.push_on_sos_note();
