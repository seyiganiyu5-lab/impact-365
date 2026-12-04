-- Let a signed-in user create their OWN profile row if it is missing
-- (e.g. accounts created before the first migration). The role is forced
-- to 'member', so nobody can make themselves admin this way.
do $$ begin
  if not exists (select 1 from pg_policies where schemaname = 'public'
                 and tablename = 'profiles' and policyname = 'profiles: insert own (member only)') then
    create policy "profiles: insert own (member only)"
      on public.profiles for insert
      with check (id = auth.uid() and role = 'member');
  end if;
end $$;
