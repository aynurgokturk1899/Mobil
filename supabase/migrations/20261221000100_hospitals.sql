begin;
create table public.hospitals (
  name text primary key check (name = btrim(name) and char_length(name) between 1 and 150),
  active boolean not null default true
);
alter table public.hospitals enable row level security;
revoke all on public.hospitals from public, anon, authenticated;
grant select on public.hospitals to anon, authenticated;
create policy hospitals_directory on public.hospitals for select
  to anon, authenticated using (active);

-- Preserve the institution name at submission, including for historical decisions.
create or replace function mobil_private.capture_application() returns trigger
language plpgsql security definer set search_path='' as $$
declare
  meta jsonb;
  selected_name text;
begin
  select raw_user_meta_data into meta from auth.users where id=new.auth_id;
  if meta->>'requested_role' in ('DOCTOR','DIETITIAN') then
    select name into selected_name from public.hospitals
      where active and name = meta->>'requested_hospital' for share;
    if not found then
      raise exception 'Aktif bir hastane seçin.' using errcode='23514';
    end if;
    insert into mobil_private.expert_applications(applicant,requested_role,institution)
      values(new.id,meta->>'requested_role',selected_name);
  end if;
  return new;
end $$;
commit;