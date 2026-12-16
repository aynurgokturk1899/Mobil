-- Isolated PostgreSQL only. Supabase Auth stand-in, never run on a remote project.
create role anon;
create role authenticated;
create role service_role bypassrls;
create schema auth;
create table auth.users(id uuid primary key);
create function auth.uid() returns uuid language sql stable as $$
 select current_setting('request.jwt.claim.sub',true)::uuid
$$;
grant usage on schema auth to authenticated;
insert into auth.users select lpad(i::text,32,'0')::uuid from generate_series(1,4) i;
\ir ../migrations/20261214000100_initial.sql
begin;
do $$begin
 assert (select count(*) from pg_tables where schemaname='public' and rowsecurity)=15;
end$$;
insert into public.users(auth_id,username,role) values
 ('00000000000000000000000000000002','doc','DOCTOR'),
 ('00000000000000000000000000000003','diet','DIETITIAN'),
 ('00000000000000000000000000000004','other','PATIENT');
set local role authenticated;
set local request.jwt.claim.sub='00000000000000000000000000000001';
insert into public.users(username) values('patient');
insert into public.patient_connection(patient_id,clinician_id) values(4,1),(4,2);
insert into public.water_tracking(patient_id,amount_ml) values(4,250),(4,300);
do $$begin
 assert (select sum(amount_ml) from public.water_tracking)=550;
 begin
  update public.users set role='DOCTOR';
  raise exception 'role change';
 exception when insufficient_privilege then null; end;
 begin
  perform active_word_id from public.game_rooms;
  raise exception 'word exposed';
 exception when insufficient_privilege then null; end;
 update public.patient_connection set approved=true;
 assert not found;
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000002';
do $$begin
 assert (select count(*) from public.pending_requests)=1;
 assert not exists(select from public.users where id=4);
end$$;
update public.patient_connection set approved=true where patient_id=4;
insert into public.medication_schedule(patient_id,doctor_id,medication_name,dosage,period,day,start_date)
 values(4,1,'Demo','Demo','12:00',0,current_date);
set local request.jwt.claim.sub='00000000000000000000000000000003';
update public.patient_connection set approved=true where patient_id=4;
insert into public.meal_schedule(patient_id,dietitian_id,day,meal_name,portion) values(4,2,0,'Demo','Demo');
do $$begin
 assert (select count(*) from public.medication_schedule)=1;
 update public.medication_schedule set dosage='X';
 assert not found;
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000001';
insert into public.medication_logs(schedule_id,local_date,taken) values(1,current_date,true);
insert into public.meal_logs(schedule_id,local_date,completed) values(1,current_date,true);
insert into public.messages(sender_id,recipient_id,content,client_id) values(4,1,'demo',gen_random_uuid());
do $$begin
 assert (select count(*) from public.notifications)=2;
 begin
  insert into public.medication_logs(schedule_id,local_date,taken) values(1,current_date,true);
  raise exception 'duplicate';
 exception when unique_violation then null; end;
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000004';
do $$begin
 assert not exists(select from public.messages);
 assert not exists(select from public.water_tracking);
 assert not exists(select from public.meal_logs);
end$$;
set local request.jwt.claim.sub='00000000000000000000000000000001';
delete from public.patient_connection where clinician_id=1;
set local request.jwt.claim.sub='00000000000000000000000000000002';
do $$begin
 assert not exists(select from public.messages);
 assert not exists(select from public.users where id=4);
 assert not exists(select from public.medication_schedule);
end$$;
rollback;
\echo PASS
