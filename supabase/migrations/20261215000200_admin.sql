-- Run once in SQL Editor after the initial schema.
begin;
alter table public.users drop constraint users_role_check;
alter table public.users add constraint users_role_check
 check (role in ('PATIENT','DOCTOR','DIETITIAN','ADMIN'));

create table mobil_private.expert_applications (
 applicant bigint primary key references public.users(id) on delete cascade,
 requested_role text not null check (requested_role in ('DOCTOR','DIETITIAN')),
 institution text,
 status text not null default 'PENDING' check(status in ('PENDING','APPROVED','REJECTED')),
 submitted_at timestamptz not null default now(),
 reviewed_at timestamptz,
 reviewer bigint references public.users(id),
 check (reviewer is distinct from applicant),
 check ((status='PENDING' and reviewer is null and reviewed_at is null)
     or (status<>'PENDING' and reviewer is not null and reviewed_at is not null))
);
alter table mobil_private.expert_applications enable row level security;
revoke all on mobil_private.expert_applications from public, anon, authenticated;

-- Freeze the application at profile creation. Client metadata cannot grant a role.
create function mobil_private.capture_application() returns trigger
language plpgsql security definer set search_path='' as $$
begin
 insert into mobil_private.expert_applications(applicant,requested_role,institution)
 select new.id,a.raw_user_meta_data->>'requested_role',
        nullif(left(btrim(a.raw_user_meta_data->>'requested_hospital'),150),'')
 from auth.users a where a.id=new.auth_id
 and a.raw_user_meta_data->>'requested_role' in ('DOCTOR','DIETITIAN');
 return new;
end $$;
revoke all on function mobil_private.capture_application() from public,anon,authenticated;
create trigger capture_expert after insert on public.users
for each row when(new.role='PATIENT') execute function mobil_private.capture_application();

insert into mobil_private.expert_applications(applicant,requested_role,institution)
select p.id,a.raw_user_meta_data->>'requested_role',
       nullif(left(btrim(a.raw_user_meta_data->>'requested_hospital'),150),'')
from public.users p join auth.users a on a.id=p.auth_id
where p.role='PATIENT' and a.raw_user_meta_data->>'requested_role' in ('DOCTOR','DIETITIAN')
on conflict do nothing;

create function public.my_expert_application()
returns table(requested_role text,status text)
language sql stable security definer set search_path='' as $$
 select e.requested_role,e.status from mobil_private.expert_applications e
 join public.users p on p.id=e.applicant
 where p.auth_id=auth.uid() and p.role='PATIENT' and e.status in ('PENDING','REJECTED')
$$;

create function public.admin_applications()
returns table(applicant bigint,username text,email text,requested_role text,institution text,status text,submitted_at timestamptz,reviewed_at timestamptz)
language plpgsql stable security definer set search_path='' as $$
begin
 if not exists(select 1 from public.users where auth_id=auth.uid() and role='ADMIN') then
   raise exception 'Admin required' using errcode='42501';
 end if;
 return query select p.id,p.username,a.email::text,e.requested_role,e.institution,e.status,e.submitted_at,e.reviewed_at
 from mobil_private.expert_applications e
 join public.users p on p.id=e.applicant join auth.users a on a.id=p.auth_id
 where a.email_confirmed_at is not null and (e.status<>'PENDING' or p.role='PATIENT')
 order by (e.status='PENDING') desc, coalesce(e.reviewed_at,e.submitted_at) desc,p.id;
end $$;

create function public.review_expert(p_applicant bigint,p_approve boolean)
returns void language plpgsql security definer set search_path='' as $$
declare actor bigint; item mobil_private.expert_applications%rowtype;
begin
 select id into actor from public.users where auth_id=auth.uid() and role='ADMIN' for share;
 if actor is null or actor=p_applicant then
   raise exception 'Admin required' using errcode='42501';
 end if;
 select * into item from mobil_private.expert_applications
 where applicant=p_applicant and status='PENDING' for update;
 if not found or p_approve is null then raise exception 'No pending application'; end if;
 perform 1 from public.users p join auth.users a on a.id=p.auth_id
 where p.id=p_applicant and p.role='PATIENT' and a.email_confirmed_at is not null for update of p;
 if not found then raise exception 'Account unavailable'; end if;
 if p_approve then
   update public.users set role=item.requested_role,hospital=item.institution where id=p_applicant;
 end if;
 update mobil_private.expert_applications set
 status=case when p_approve then 'APPROVED' else 'REJECTED' end,
 reviewer=actor,reviewed_at=now() where applicant=p_applicant;
 insert into public.notifications(user_id,kind,event_key)
 values(p_applicant,case when p_approve then 'expert_approved' else 'expert_rejected' end,
 'expert-review:'||p_applicant::text);
end $$;
revoke all on function public.my_expert_application(),public.admin_applications(),public.review_expert(bigint,boolean) from public,anon,authenticated;
grant execute on function public.my_expert_application(),public.admin_applications(),public.review_expert(bigint,boolean) to authenticated;
commit;
