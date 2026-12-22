-- Disposable database only, after admin.sql
\set ON_ERROR_STOP on
\ir ../migrations/20261221000100_hospitals.sql
begin;
insert into public.hospitals(name,active) values ('Active',true),('Inactive',false);
set local role anon;
do $$begin
 assert (select array_agg(name) from public.hospitals)=array['Active'];
 assert not has_table_privilege('public.hospitals','INSERT');
end$$;
reset role;
update auth.users set raw_user_meta_data='{"requested_role":"DIETITIAN","requested_hospital":"Inactive"}' where id::text like '%3';
do $$begin
 begin
 insert into public.users(auth_id,username) values ('00000000000000000000000000000003','Invalid');
 raise exception 'Inactive hospital accepted';
 exception when check_violation then null;
 end;
end$$;
update auth.users set raw_user_meta_data='{"requested_role":"DIETITIAN","requested_hospital":"Active"}' where id::text like '%3';
insert into public.users(auth_id,username) values ('00000000000000000000000000000003','NewDietitian');
set local role authenticated;
set local request.jwt.claim.sub='00000000000000000000000000000001';
do $$declare candidate bigint;
begin
 select applicant into strict candidate from public.admin_applications()
 where requested_role='DIETITIAN' and status='PENDING' and institution='Active';
 perform public.review_expert(candidate,true);
end$$;
reset role;
do $$begin
 assert exists(select from public.users where username='NewDietitian' and hospital='Active' and role='DIETITIAN');
end$$;
rollback;
\echo HOSPITALS_PASS