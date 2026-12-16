-- Yalnız proje yöneticisi. Önce ilk sorguyu tek başına çalıştır.
select p.auth_id, p.username, a.email, p.role,
       a.raw_user_meta_data->>'requested_role' as requested_role,
       a.raw_user_meta_data->>'requested_hospital' as requested_hospital
from public.users p join auth.users a on a.id=p.auth_id
where p.role='PATIENT' and a.raw_user_meta_data->>'requested_role'='DOCTOR'
and a.email_confirmed_at is not null;

-- Hesabı ve kurumu doğrula. Aşağıdaki boş değere yalnız ilgili hesabın auth_id değerini yaz.
-- Sonra yalnız bu UPDATE sorgusunu çalıştır. Boş değer hiçbir hesabı değiştirmez.
update public.users p
set role='DOCTOR', hospital=nullif(trim(a.raw_user_meta_data->>'requested_hospital'),'')
from auth.users a
where p.auth_id=a.id and p.auth_id::text=''
and p.role='PATIENT' and a.email_confirmed_at is not null
and a.raw_user_meta_data->>'requested_role'='DOCTOR'
returning p.username,p.role,p.hospital;
