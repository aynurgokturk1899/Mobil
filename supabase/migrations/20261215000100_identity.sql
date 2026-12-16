-- Run once after 20261214000100_initial.sql.
begin;
create table mobil_private.login_ids (
 auth_id uuid primary key references auth.users(id) on delete cascade,
 digest text not null unique check (digest ~ '^[0-9a-f]{64}$')
);
create table mobil_private.login_attempts (
 bucket text primary key,
 started_at timestamptz not null,
 attempts int not null
);
alter table mobil_private.login_ids enable row level security;
alter table mobil_private.login_attempts enable row level security;
revoke all on mobil_private.login_ids, mobil_private.login_attempts from public,anon,authenticated;

-- The Edge Function derives account from a verified access token.
create function public.bind_login_id(account uuid, fingerprint text)
returns boolean language plpgsql security definer set search_path='' as $$
begin
 if not exists(select 1 from auth.users where id=account and email_confirmed_at is not null) then
   return false;
 end if;
 insert into mobil_private.login_ids(auth_id,digest) values(account,fingerprint)
 on conflict do nothing;
 return exists(select 1 from mobil_private.login_ids where auth_id=account and digest=fingerprint);
end $$;

create function public.resolve_login(alias_name text, fingerprint text, throttle_key text)
returns table(account uuid, address text) language plpgsql security definer set search_path='' as $$
declare hits int;
begin
 if (alias_name is null)=(fingerprint is null) or throttle_key !~ '^[0-9a-f]{64}$' then return; end if;
 delete from mobil_private.login_attempts where started_at < now()-interval '15 minutes';
 insert into mobil_private.login_attempts as a values(throttle_key,now(),1)
 on conflict(bucket) do update set attempts=a.attempts+1 returning attempts into hits;
 if hits>10 then return; end if;
 return query
 select u.id,u.email::text from auth.users u
 where u.email_confirmed_at is not null and u.id=case
 when fingerprint is not null then (select x.auth_id from mobil_private.login_ids x where x.digest=fingerprint)
 else (select p.auth_id from public.users p where p.username=alias_name) end;
end $$;
revoke all on function public.bind_login_id(uuid,text), public.resolve_login(text,text,text) from public, anon, authenticated;
grant execute on function public.bind_login_id(uuid,text), public.resolve_login(text,text,text) to service_role;

-- Reserve the numeric identifier namespace. Existing profiles remain intact.
alter table public.users add constraint username_not_identity
 check (btrim(username) !~ '^[0-9]{11}$') not valid;
commit;
