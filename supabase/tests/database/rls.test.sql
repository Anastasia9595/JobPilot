begin;
select plan(14);

-- RLS is switched on for every table
select ok((select relrowsecurity from pg_class where oid = 'public.settings'::regclass), 'settings has RLS');
select ok((select relrowsecurity from pg_class where oid = 'public.jobs'::regclass), 'jobs has RLS');
select ok((select relrowsecurity from pg_class where oid = 'public.applications'::regclass), 'applications has RLS');

-- Two test users
insert into auth.users (id, instance_id, aud, role, email)
values
  ('00000000-0000-0000-0000-00000000000a', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'a@test.local'),
  ('00000000-0000-0000-0000-00000000000b', '00000000-0000-0000-0000-000000000000', 'authenticated', 'authenticated', 'b@test.local');

-- User A creates a job and an application (user_id comes from the default auth.uid())
set local role authenticated;
select set_config('request.jwt.claims', '{"sub":"00000000-0000-0000-0000-00000000000a","role":"authenticated"}', true);

insert into public.jobs (id, source, external_url, title)
values ('10000000-0000-0000-0000-000000000001', 'test', 'https://example.com/1', 'Job of A');
insert into public.applications (job_id) values ('10000000-0000-0000-0000-000000000001');
insert into public.settings (region) values ('Kassel');

select is((select user_id from public.jobs limit 1), '00000000-0000-0000-0000-00000000000a'::uuid, 'user_id defaults to auth.uid()');
select is((select count(*)::int from public.jobs), 1, 'A sees own job');

-- User B sees nothing of A and cannot change it
select set_config('request.jwt.claims', '{"sub":"00000000-0000-0000-0000-00000000000b","role":"authenticated"}', true);

select is((select count(*)::int from public.jobs), 0, 'B cannot read A''s jobs');
select is((select count(*)::int from public.applications), 0, 'B cannot read A''s applications');
select is((select count(*)::int from public.settings), 0, 'B cannot read A''s settings');

with u as (update public.jobs set title = 'hacked' returning 1)
select is((select count(*)::int from u), 0, 'B cannot update A''s job');
with d as (delete from public.jobs returning 1)
select is((select count(*)::int from d), 0, 'B cannot delete A''s job');

select throws_ok(
  $$insert into public.jobs (user_id, source, external_url, title)
    values ('00000000-0000-0000-0000-00000000000a', 'test', 'https://example.com/2', 'forged')$$,
  '42501', null, 'B cannot insert a job for A');

select throws_ok(
  $$insert into public.applications (job_id) values ('10000000-0000-0000-0000-000000000001')$$,
  null, null, 'B cannot attach an application to A''s job');

-- Anonymous users see nothing (RLS has no policy for anon)
reset role;
set local role anon;
select is((select count(*)::int from public.jobs), 0, 'anon sees no jobs');

-- Duplicate job URL per user is rejected
reset role;
select throws_ok(
  $$insert into public.jobs (user_id, source, external_url, title)
    values ('00000000-0000-0000-0000-00000000000a', 'test', 'https://example.com/1', 'dup')$$,
  '23505', null, 'duplicate external_url per user is rejected');

select * from finish();
rollback;
