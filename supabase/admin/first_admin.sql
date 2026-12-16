-- Create a separate, confirmed Auth account first. Paste only its UID below.
do $$
declare
 target uuid := 'YONETICI_UID'::uuid;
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
