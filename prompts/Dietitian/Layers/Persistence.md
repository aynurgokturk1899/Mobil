# Veri erişimi

[Kabul ve renk dizini](../../00_Kabul_ve_Renk_Dizini.md) · [Görseller](../../Ekran_Dizini.md)

ClinicianRepository üzerinden patient_connection, pending_requests ve messages sorgularını birlikte al. Onaylı danışanları kullanıcı adına göre, bekleyenleri eskiden yeniye, gelen mesajları sent_at ve id azalan sırada getir. Aktif planlar archived_at boş satırlardır. Gün, ardından id artan sıralama kullan.

Diyetisyen yazma hedefi yalnız meal_schedule. Yeni satıra patient_id ve oturumdan dietitian_id ekle. Güncelleme koşulları sahip, danışan ve plan kimliğini birlikte içerir. Arşivlerken yalnız archived_at alanına UTC zaman damgası yaz. medication_schedule salt okunur. Şema veya kimlik doğrulama altyapısını değiştirme.

Sunucu bağlantısı yoksa testte aynı arayüzü uygulayan sahte repository kullan. Gerçek yöntemi çalıştırmadıysan sonucu belirt.

## Uygulama ayrıntıları

Veri sorgularını oturum sahibinin kimliğiyle sınırla. Arşivlenmiş planları etkin listeden çıkar. İlaç ve öğün sorgularını ayrı tut. Boş sorgu sonucu ile bağlantı hatasını ayırt et. Ekranı yenilerken başka kullanıcıya ait önbelleği gösterme.
