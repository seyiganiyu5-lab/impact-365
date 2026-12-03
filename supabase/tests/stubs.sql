-- Minimal stand-ins for what Supabase provides, so the migrations and the
-- rule tests run on a plain Postgres (locally or in GitHub Actions).
-- Never run this on the real Supabase project.

do $$ begin
  create role anon; create role authenticated; create role service_role;
exception when duplicate_object then null; end $$;

-- Supabase gives these roles access to new tables; RLS then decides.
grant usage on schema public to anon, authenticated, service_role;
alter default privileges in schema public grant all on tables to anon, authenticated, service_role;
alter default privileges in schema public grant all on sequences to anon, authenticated, service_role;
alter default privileges in schema public grant execute on functions to anon, authenticated, service_role;

create schema auth;
create table auth.users (id uuid primary key, email text, raw_user_meta_data jsonb default '{}', raw_app_meta_data jsonb default '{}');
create function auth.uid() returns uuid language sql stable
  as $$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $$;
grant usage on schema auth to anon, authenticated, service_role;

create schema storage;
create table storage.buckets (id text primary key, name text, public bool, file_size_limit bigint, allowed_mime_types text[]);
create table storage.objects (id uuid default gen_random_uuid(), bucket_id text, name text, owner uuid);
alter table storage.objects enable row level security;
create function storage.foldername(name text) returns text[] language sql as $$ select string_to_array(name, '/') $$;

create schema net;
create function net.http_post(url text, body jsonb default '{}', params jsonb default '{}',
  headers jsonb default '{}', timeout_milliseconds int default 1000)
  returns bigint language sql as $$ select 1::bigint $$;

create schema cron;
create table cron.job (jobid serial, jobname text, schedule text, command text);
create function cron.schedule(n text, s text, c text) returns bigint language plpgsql as $$
declare i bigint;
begin
  delete from cron.job where jobname = n;
  insert into cron.job (jobname, schedule, command) values (n, s, c) returning jobid into i;
  return i;
end $$;
create function cron.unschedule(n text) returns boolean language plpgsql
  as $$ begin delete from cron.job where jobname = n; return true; end $$;

create publication supabase_realtime;
