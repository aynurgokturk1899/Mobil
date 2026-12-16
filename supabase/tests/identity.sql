-- Isolated local PostgreSQL only, after tests/local.sql
\set ON_ERROR_STOP on
alter table auth.users add column email text, add column email_confirmed_at timestamptz;
update auth.users set email='demo@example.test', email_confirmed_at=now();
\ir ../migrations/20261215000100_identity.sql
begin;
insert into public.users(auth_id,username) select id,'example' from auth.users order by id limit 1;
set local role authenticated;
do $$begin
 assert not has_function_privilege(current_user,'public.resolve_login(text,text,text)','execute');
 assert not has_function_privilege(current_user,'public.bind_login_id(uuid,text)','execute');
 assert not has_table_privilege(current_user,'mobil_private.login_ids','select');
end$$;
set local role service_role;
do $$declare
 a uuid:='00000000000000000000000000000001';
 b uuid:='00000000000000000000000000000002';
 d text:=repeat('a',64);
begin
 assert public.bind_login_id(a,d);
 assert public.bind_login_id(a,d);
 assert not public.bind_login_id(b,d);
 assert not public.bind_login_id(a,repeat('b',64));
 assert exists(select from public.resolve_login('example',null,repeat('b',64)) where account=a);
 for i in 1..10 loop
 assert exists(select from public.resolve_login(null,d,d) where account=a);
 end loop;
 assert not exists(select from public.resolve_login(null,d,d));
end$$;
rollback;
\echo IDENTITY_PASS
