begin;
create table if not exists public.hospitals (
  name text primary key check (name = btrim(name) and char_length(name) between 1 and 150),
  active boolean not null default true
);
alter table public.hospitals enable row level security;
revoke all on public.hospitals from public, anon, authenticated;
grant select on public.hospitals to anon, authenticated;
drop policy if exists hospitals_directory on public.hospitals;
create policy hospitals_directory on public.hospitals for select
  to anon, authenticated using (active);

-- Preserve the institution name at submission, including for historical decisions.
create or replace function mobil_private.capture_application() returns trigger
language plpgsql security definer set search_path='' as $$
declare
  meta jsonb;
  selected_name text;
begin
  select raw_user_meta_data into meta from auth.users where id=new.auth_id;
  if meta->>'requested_role' in ('DOCTOR','DIETITIAN') then
    select name into selected_name from public.hospitals
      where active and name = meta->>'requested_hospital' for share;
    if not found then
      raise exception 'Aktif bir hastane seçin.' using errcode='23514';
    end if;
    insert into mobil_private.expert_applications(applicant,requested_role,institution)
      values(new.id,meta->>'requested_role',selected_name);
  end if;
  return new;
end $$;
-- Kaynaklar: docs/hastaneler.md
alter table public.hospitals add column if not exists city text;

insert into public.hospitals(city,name) values
  ('Adana', 'Adana Şehir Hastanesi'),
  ('Adıyaman', 'Adıyaman Eğitim ve Araştırma Hastanesi'),
  ('Afyonkarahisar', 'Afyonkarahisar Devlet Hastanesi'),
  ('Ağrı', 'Ağrı Eğitim ve Araştırma Hastanesi'),
  ('Amasya', 'Amasya Üniversitesi Sabuncuoğlu Şerefeddin Eğitim ve Araştırma Hastanesi'),
  ('Ankara', 'Ankara Bilkent Şehir Hastanesi'),
  ('Antalya', 'Antalya Eğitim ve Araştırma Hastanesi'),
  ('Artvin', 'Artvin Devlet Hastanesi'),
  ('Aydın', 'Aydın Devlet Hastanesi'),
  ('Balıkesir', 'Balıkesir Atatürk Şehir Hastanesi'),
  ('Bilecik', 'Bilecik Eğitim ve Araştırma Hastanesi'),
  ('Bingöl', 'Bingöl Devlet Hastanesi'),
  ('Bitlis', 'Bitlis Devlet Hastanesi'),
  ('Bolu', 'Bolu İzzet Baysal Devlet Hastanesi'),
  ('Burdur', 'Burdur Devlet Hastanesi'),
  ('Bursa', 'Bursa Şehir Hastanesi'),
  ('Çanakkale', 'Çanakkale Mehmet Akif Ersoy Devlet Hastanesi'),
  ('Çankırı', 'Çankırı Devlet Hastanesi'),
  ('Çorum', 'Hitit Üniversitesi Erol Olçok Eğitim ve Araştırma Hastanesi'),
  ('Denizli', 'Denizli Devlet Hastanesi'),
  ('Diyarbakır', 'Diyarbakır Gazi Yaşargil Eğitim ve Araştırma Hastanesi'),
  ('Edirne', 'Edirne Sultan 1. Murat Devlet Hastanesi'),
  ('Elazığ', 'Elazığ Fethi Sekin Şehir Hastanesi'),
  ('Erzincan', 'Erzincan Mengücek Gazi Eğitim ve Araştırma Hastanesi'),
  ('Erzurum', 'Erzurum Şehir Hastanesi'),
  ('Eskişehir', 'Eskişehir Şehir Hastanesi'),
  ('Gaziantep', 'Gaziantep Şehir Hastanesi'),
  ('Giresun', 'Giresun Eğitim ve Araştırma Hastanesi'),
  ('Gümüşhane', 'Gümüşhane Devlet Hastanesi'),
  ('Hakkari', 'Hakkari Devlet Hastanesi'),
  ('Hatay', 'Hatay Eğitim ve Araştırma Hastanesi'),
  ('Isparta', 'Isparta Şehir Hastanesi'),
  ('Mersin', 'Mersin Şehir Hastanesi'),
  ('İstanbul', 'Başakşehir Çam ve Sakura Şehir Hastanesi'),
  ('İzmir', 'İzmir Şehir Hastanesi'),
  ('Kars', 'Kars Harakani Devlet Hastanesi'),
  ('Kastamonu', 'Kastamonu Eğitim ve Araştırma Hastanesi'),
  ('Kayseri', 'Kayseri Şehir Hastanesi'),
  ('Kırklareli', 'Kırklareli Eğitim ve Araştırma Hastanesi'),
  ('Kırşehir', 'Kırşehir Eğitim ve Araştırma Hastanesi'),
  ('Kocaeli', 'Kocaeli Şehir Hastanesi'),
  ('Konya', 'Konya Şehir Hastanesi'),
  ('Kütahya', 'Kütahya Şehir Hastanesi'),
  ('Malatya', 'Malatya Eğitim ve Araştırma Hastanesi'),
  ('Manisa', 'Manisa Şehir Hastanesi'),
  ('Kahramanmaraş', 'Kahramanmaraş Necip Fazıl Şehir Hastanesi'),
  ('Mardin', 'Mardin Eğitim ve Araştırma Hastanesi'),
  ('Muğla', 'Muğla Eğitim ve Araştırma Hastanesi'),
  ('Muş', 'Muş Devlet Hastanesi'),
  ('Nevşehir', 'Nevşehir Devlet Hastanesi'),
  ('Niğde', 'Niğde Ömer Halisdemir Üniversitesi Eğitim ve Araştırma Hastanesi'),
  ('Ordu', 'Ordu Devlet Hastanesi'),
  ('Rize', 'Rize Devlet Hastanesi'),
  ('Sakarya', 'Sakarya Eğitim ve Araştırma Hastanesi'),
  ('Samsun', 'Samsun Eğitim ve Araştırma Hastanesi'),
  ('Siirt', 'Siirt Eğitim ve Araştırma Hastanesi'),
  ('Sinop', 'Sinop Atatürk Devlet Hastanesi'),
  ('Sivas', 'Sivas Numune Hastanesi'),
  ('Tekirdağ', 'Tekirdağ Dr. İsmail Fehmi Cumalıoğlu Şehir Hastanesi'),
  ('Tokat', 'Tokat Devlet Hastanesi'),
  ('Trabzon', 'Trabzon Kanuni Eğitim ve Araştırma Hastanesi'),
  ('Tunceli', 'Tunceli Devlet Hastanesi'),
  ('Şanlıurfa', 'Şanlıurfa Mehmet Akif İnan Eğitim ve Araştırma Hastanesi'),
  ('Uşak', 'Uşak Eğitim ve Araştırma Hastanesi'),
  ('Van', 'Van Eğitim ve Araştırma Hastanesi'),
  ('Yozgat', 'Yozgat Şehir Hastanesi'),
  ('Zonguldak', 'Zonguldak Atatürk Devlet Hastanesi'),
  ('Aksaray', 'Aksaray Eğitim ve Araştırma Hastanesi'),
  ('Bayburt', 'Bayburt Devlet Hastanesi'),
  ('Karaman', 'Karaman Eğitim ve Araştırma Hastanesi'),
  ('Kırıkkale', 'Kırıkkale Yüksek İhtisas Hastanesi'),
  ('Batman', 'Batman Eğitim ve Araştırma Hastanesi'),
  ('Şırnak', 'Şırnak Devlet Hastanesi'),
  ('Bartın', 'Bartın Devlet Hastanesi'),
  ('Ardahan', 'Ardahan Devlet Hastanesi'),
  ('Iğdır', 'Iğdır Devlet Hastanesi'),
  ('Yalova', 'Yalova Eğitim ve Araştırma Hastanesi'),
  ('Karabük', 'Karabük Eğitim ve Araştırma Hastanesi'),
  ('Kilis', 'Kilis Prof. Dr. Alaeddin Yavaşca Devlet Hastanesi'),
  ('Osmaniye', 'Osmaniye Eğitim ve Araştırma Hastanesi'),
  ('Düzce', 'Düzce Atatürk Devlet Hastanesi')
on conflict (name) do update set city = excluded.city
where hospitals.city is null;

commit;

select count(*) as aktif_hastane, count(distinct city) as aktif_il
from public.hospitals where active;