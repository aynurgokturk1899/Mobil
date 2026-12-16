-- Run only in the disposable local cluster after local.sql and identity.sql
\set ON_ERROR_STOP on
alter table auth.users add column raw_user_meta_data jsonb;
update auth.users set raw_user_meta_data='{"requested_role":"DOCTOR","requested_hospital":"Demo"}' where id::text like '%2';
insert into public.users(auth_id,username) values('00000000000000000000000000000002','Applicant');
\ir ../migrations/20261215000200_admin.sql
-- Create a separate, confirmed Auth account first. Paste only its UID below.
do $$
declare
 target uuid := '00000000000000000000000000000001'::uuid;
begin
 if target is null then raise exception 'Yönetici UID gerekli'; end if;
 lock table public.users in share row exclusive mode;
 if exists(select 1 from public.users where role='ADMIN') then raise exception 'Yönetici zaten var'; end if;
 if not exists(select 1 from auth.users where id=target and email_confirmed_at is not null) then
   raise exception 'Doğrulanmış hesap bulunamadı';
 end if;
 if exists(select 1 from public.users where auth_id=target) then
   raise exception 'Yeni ve ayrı bir yönetici hesabı kullanın';
 end if;
 insert into public.users(auth_id,username,role) values(target,'Yönetici','ADMIN');
end $$;

begin;
update auth.users set raw_user_meta_data='{"requested_role":"DIETITIAN"}' where id::text like '%3';
update auth.users set raw_user_meta_data='{"requested_role":"ADMIN"}' where id::text like '%4';
insert into public.users(auth_id,username) values ('00000000000000000000000000000003','Dietetics'),('00000000000000000000000000000004','Test');
update auth.users set raw_user_meta_data='{"requested_role":"ADMIN"}' where id::text like '%2';
set local role authenticated;
set local request.jwt.claim.sub='00000000000000000000000000000004';
do $$begin
 assert not has_function_privilege('anon','public.admin_applications()','execute');
 assert not exists(select from public.my_expert_application());
 assert exists(select from public.users where username='Test' and role='PATIENT');
 begin perform public.admin_applications(); raise exception 'list exposed'; exception when insufficient_privilege then null; end;
 begin perform public.review_expert(1,true); raise exception 'review exposed'; exception when insufficient_privilege then null; end;
 begin update public.users set role='ADMIN'; raise exception 'role exposed'; exception when insufficient_privilege then null; end;
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000001';
do $$declare d bigint; t bigint;
begin
 assert (select count(*) from public.admin_applications())=2;
 assert (select count(*) from public.users)=1;
 select applicant into d from public.admin_applications() where requested_role='DOCTOR';
 select applicant into t from public.admin_applications() where requested_role='DIETITIAN';
 perform public.review_expert(d,true);
 perform public.review_expert(t,false);
 begin perform public.review_expert(d,false); raise exception 'second decision' using errcode='22000'; exception when raise_exception then null; end;
 assert (select count(*) from public.admin_applications() where status='APPROVED')=1;
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000002';
do $$begin
 assert exists(select from public.users where role='DOCTOR' and hospital='Demo');
 assert not exists(select from public.my_expert_application());
 assert exists(select from public.notifications where kind='expert_approved');
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000003';
do $$begin
 assert exists(select from public.my_expert_application() where status='REJECTED');
 assert exists(select from public.users where role='PATIENT');
end$$;
rollback;
\echo ADMIN_PASS
