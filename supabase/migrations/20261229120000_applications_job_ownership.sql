-- Close an ownership gap: applications.job_id only checked that a job exists,
-- not that it belongs to the same user. A composite foreign key makes the
-- database itself enforce (job_id, user_id) -> jobs (id, user_id).

alter table public.jobs
  add constraint jobs_id_user_id_key unique (id, user_id);

alter table public.applications
  drop constraint applications_job_id_fkey;

alter table public.applications
  add constraint applications_job_owner_fkey
  foreign key (job_id, user_id) references public.jobs (id, user_id)
  on delete cascade;
