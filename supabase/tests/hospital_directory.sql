-- Run after hospitals.sql in the disposable test cluster.
\set ON_ERROR_STOP on
\ir ../migrations/20261221000200_hospitals_81_il.sql
\ir ../migrations/20261221000200_hospitals_81_il.sql
begin;
set local role anon;
do $$begin
 assert (select count(*) from public.hospitals)=81;
 assert (select count(distinct city) from public.hospitals)=81;
end$$;
rollback;