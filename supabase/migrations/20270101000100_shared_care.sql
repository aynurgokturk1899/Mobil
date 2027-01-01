begin;

-- Keep team conversations independent of the patient inbox.
create table public.care_messages (
 id bigint generated always as identity primary key,
 patient_id bigint not null references public.users(id),
 sender_id bigint not null references public.users(id),
 recipient_id bigint not null references public.users(id),
 content text not null check (btrim(content) <> ''),
 client_id text not null,
 sent_at timestamptz not null default now(),
 unique(sender_id,client_id)
);
create index care_thread on public.care_messages(patient_id,sender_id,recipient_id,id desc);
alter table public.care_messages enable row level security;
revoke all on public.care_messages from public,anon,authenticated;
grant select,insert(patient_id,sender_id,recipient_id,content,client_id)
 on public.care_messages to authenticated;

create function mobil_private.shared_care(p bigint,a bigint,b bigint)
returns boolean language sql stable security definer set search_path='' as $$
 select mobil_private.me() in (a,b)
 and mobil_private.has_role(p,'PATIENT')
 and mobil_private.linked(p,a) and mobil_private.linked(p,b)
 and ((mobil_private.has_role(a,'DOCTOR') and mobil_private.has_role(b,'DIETITIAN'))
 or (mobil_private.has_role(b,'DOCTOR') and mobil_private.has_role(a,'DIETITIAN')))
$$;
revoke all on function mobil_private.shared_care(bigint,bigint,bigint) from public,anon;
grant execute on function mobil_private.shared_care(bigint,bigint,bigint) to authenticated;
create policy team_read on public.care_messages for select to authenticated
 using (mobil_private.shared_care(patient_id,sender_id,recipient_id));
create policy team_send on public.care_messages for insert to authenticated
 with check (sender_id=mobil_private.me() and mobil_private.shared_care(patient_id,sender_id,recipient_id));

create function public.care_contacts()
returns table(peer_id bigint,peer_name text,patient_id bigint,patient_name text,last_message text,last_time timestamptz)
language sql stable security definer set search_path='' as $$
 select u.id,u.username,p.id,p.username,m.content,m.sent_at
 from public.patient_connection a
 join public.patient_connection b on b.patient_id=a.patient_id
 join public.users p on p.id=a.patient_id
 join public.users u on u.id=b.clinician_id
 left join lateral (
   select c.content,c.sent_at from public.care_messages c
   where c.patient_id=p.id and c.sender_id=u.id and c.recipient_id=a.clinician_id
   order by c.id desc limit 1
 ) m on true
 where a.clinician_id=mobil_private.me() and a.approved and b.approved
 and mobil_private.shared_care(p.id,a.clinician_id,u.id)
 order by m.sent_at desc nulls last,u.username,p.username
$$;

create function public.admin_patients()
returns table(patient_id bigint,patient_name text,experts jsonb)
language plpgsql stable security definer set search_path='' as $$
begin
 if not mobil_private.has_role(mobil_private.me(),'ADMIN') then
   raise exception 'Admin required' using errcode='42501';
 end if;
 return query
 select p.id,p.username,coalesce((
   select jsonb_agg(jsonb_build_object('name',u.username,'role',u.role,'approved',c.approved)
                    order by u.username)
   from public.patient_connection c join public.users u on u.id=c.clinician_id
   where c.patient_id=p.id and u.role in ('DOCTOR','DIETITIAN')
 ),'[]'::jsonb)
 from public.users p where p.role='PATIENT'
 and not exists(select 1 from mobil_private.expert_applications e where e.applicant=p.id and e.status='PENDING')
 order by p.username,p.id;
end $$;
revoke all on function public.admin_patients(),public.care_contacts() from public,anon;
grant execute on function public.admin_patients(),public.care_contacts() to authenticated;
commit;
