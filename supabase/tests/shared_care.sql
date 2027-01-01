-- Isolated test database only, after local.sql, identity.sql and admin.sql.
\set ON_ERROR_STOP on
\ir ../migrations/20270101000100_shared_care.sql
begin;
insert into auth.users(id) select lpad(i::text,32,'0')::uuid from generate_series(5,10) i;
insert into public.users(id,auth_id,username,role)
 select 100+i,lpad(i::text,32,'0')::uuid,'case'||i,
 case i when 5 then 'DOCTOR' when 6 then 'DIETITIAN' when 10 then 'DOCTOR' else 'PATIENT' end
 from generate_series(5,10) i;
insert into public.patient_connection(patient_id,clinician_id,approved) values
 (107,105,true),(107,106,true),(108,105,true),(108,106,false),(107,110,true);
set local role authenticated;
set local request.jwt.claim.sub='00000000000000000000000000000005';
do $$begin
 assert (select count(*) from public.care_contacts())=1;
 begin perform public.admin_patients(); raise exception 'directory exposed'; exception when insufficient_privilege then null;end;
 begin insert into public.care_messages(patient_id,sender_id,recipient_id,content,client_id)
 values(108,105,106,'pending','p'); raise exception 'pending allowed'; exception when insufficient_privilege then null;end;
 begin insert into public.care_messages(patient_id,sender_id,recipient_id,content,client_id)
 values(107,105,110,'same','s'); raise exception 'same role allowed'; exception when insufficient_privilege then null;end;
end$$;
insert into public.care_messages(patient_id,sender_id,recipient_id,content,client_id) values(107,105,106,'ok','a');
set local request.jwt.claim.sub='00000000000000000000000000000006';
do $$begin
 assert exists(select from public.care_contacts() where peer_id=105 and last_message='ok');
 assert (select count(*) from public.care_messages)=1;
end$$;
insert into public.care_messages(patient_id,sender_id,recipient_id,content,client_id) values(107,106,105,'reply','b');
set local request.jwt.claim.sub='00000000000000000000000000000007';
do $$begin
 assert not exists(select from public.care_messages);
 assert not exists(select from public.care_contacts());
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000001';
do $$begin
 assert not exists(select from public.care_messages);
 assert exists(select from public.admin_patients() where patient_id=109 and experts='[]'::jsonb);
 assert exists(select from public.admin_patients() where patient_id=108 and jsonb_array_length(experts)=2);
end$$;
reset role;
update public.patient_connection set approved=false where patient_id=107 and clinician_id=106;
set local role authenticated;
set local request.jwt.claim.sub='00000000000000000000000000000005';
do $$begin
 assert not exists(select from public.care_messages);
 assert not exists(select from public.care_contacts());
end$$;
rollback;
\echo SHARED_CARE_PASS
