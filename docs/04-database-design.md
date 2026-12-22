# PostgreSQL hedef şeması

İlk sekiz tablo Jakarta SQL kaynağından uyarlanır. Diğer yedi tablo mobil sürüm için eklendi. [Kurulum ve SQL dosyası](../supabase/README.md) yerel PostgreSQL testinden geçti. Uzak kurulum bekliyor. Auth sistem tabloları sayıya dahil değildir.

id = bigint kimlik ve birincil anahtar. Oklar hedef tablonun id alanına bigint dış anahtardır. UFK = users.id, P = hasta rolündeki users.id, U = tekil, T = timestamptz, D = 1–7 arası ISO gün numarası veya her gün için 0. ? boş olabilir. Türü yazılmamış düz alanlar text. Rol ve durum değerlerini CHECK ile sınırla.

| # | Tablo | Alanlar | Bütünlük |
|---|---|---|---|
| 1 | users | id, auth_id uuid U → auth.users, username U, role, email?, phone? U, birth_date date?, gender?, height numeric?, weight numeric?, hospital?, health_info? | Profil. E-posta için Auth esas alınır. |
| 2 | patient_connection | patient_id P, clinician_id UFK, approved bool, requested_at T | Birleşik anahtar iki kullanıcıdır. Başlangıçta false. Kendiyle bağlantı yasak. |
| 3 | medication_schedule | id, patient_id P, doctor_id UFK, medication_name, dosage, period time, day D, start_date date, end_date date?, instruction?, archived_at T? | Her satır bir tekrar saati. Bitiş başlangıçtan önce olamaz. |
| 4 | meal_schedule | id, patient_id P, dietitian_id UFK, day D, meal_name, portion, description?, calories int?, time_range?, archived_at T? | Porsiyon boş olamaz. Kalori negatif olamaz. |
| 5 | messages | id, sender_id UFK, recipient_id UFK, content, sent_at T, client_id uuid | Gönderen ve client_id birlikte tekil. Boş metin reddedilir. |
| 6 | game_words | id, word U, category?, active bool | Yalnız etkin kelimeler seçilir. |
| 7 | game_rooms | id, room_code U, active_word_id → game_words?, drawer_user_id UFK?, duration int, status, round_no int | Süre pozitif. BEKLIYOR → OYNUYOR → BITTI. |
| 8 | game_history | id, room_id → game_rooms U, room_code, players jsonb, ranking_json jsonb, round_count int, finished_at T | Her oda tek oyun. Sonuç anlık görüntüsü değişmez. |
| 9 | medication_logs | id, schedule_id → medication_schedule, local_date date, taken bool, updated_at T | Plan ve tarih tekil. Hasta plan üzerinden belirlenir. |
| 10 | meal_logs | id, schedule_id → meal_schedule, local_date date, completed bool, updated_at T | Plan ve tarih tekil. |
| 11 | health_measurements | id, patient_id P, metric, value numeric, unit, measured_at T | Ölçüm türü ve birim uyumlu olmalı. |
| 12 | water_tracking | id, patient_id P, amount_ml int, recorded_at T | Her ekleme ayrı kayıt. Miktar pozitif. |
| 13 | notifications | id, user_id UFK, kind, event_key, created_at T, read_at T? | Alıcı ve olay anahtarı tekil. Hassas içerik yok. |
| 14 | game_players | id, room_id → game_rooms, user_id UFK, joined_at T, left_at T? | Oda ve oyuncu tekil. |
| 15 | game_scores | id, player_id → game_players, round_no int, points int | Oyuncu ve tur tekil. Puanı sunucu hesaplar. |

## Ana ilişkiler

```mermaid
erDiagram
    users ||--o{ patient_connection : relates
    users ||--o{ medication_schedule : relates
    users ||--o{ meal_schedule : relates
    users ||--o{ messages : relates
    users ||--o{ game_rooms : relates
    game_words |o--o{ game_rooms : links
    game_rooms ||--o| game_history : links
    medication_schedule ||--o{ medication_logs : links
    meal_schedule ||--o{ meal_logs : links
    users ||--o{ health_measurements : relates
    users ||--o{ water_tracking : relates
    users ||--o{ notifications : relates
    users ||--o{ game_players : relates
    game_rooms ||--o{ game_players : links
    game_players ||--o{ game_scores : links
```

Çift kullanıcı bağlantılarını diyagramda tek çizgi temsil eder. Örneğin mesajın göndereni ve alıcısı ayrı dış anahtarlardır. Silme için geçmişi olan planları arşivle, oyun ve takip geçmişine bağlı üst satırların fiziksel silinmesini engelle.

## Geçiş kontrolü

- Kaynak users.id değerlerini koru. Yeni auth_id eşleşmesini doğrulanmış hesapla kur. Eski password ve tc_no alanlarını taşıma. Doğum tarihini ve sayısal ölçüleri dönüştürürken hatalı satırları ayır. Eski telefon zorunluluğunun kaldırılması öneridir.
- Kaynak day ve period metinlerini gün ve saat bilgisine eşle. Belirsiz saatleri otomatik tahmin etme. Flutter isTaken ve isCompleted değerlerini ilgili günün log kaydından üret.
- Oyun kelimesi metnini kelime kimliğine, geçmiş oda kodunu oda kimliğine eşle. Eski oyuncu ve sıralama metinlerini JSON olarak doğrula. Eşleşmeyen kayıtları raporla.
- Deneme aktarımında tablo bazında satır sayısı, yetim anahtar, çift kayıt ve rol uyumunu kontrol et. Başarısız işlemde geri al. Kaynak veritabanını değiştirme.



## G10 • Özel başvuru tablosu

mobil_private.expert_applications içinde applicant (PK, users.id), requested_role, institution, status, submitted_at, reviewed_at ve reviewer (users.id) tutulur. Durum PENDING iken bir kez APPROVED veya REJECTED olabilir. [Yönetici kurulumu](../supabase/admin/README.md).

## 16. uygulama tablosu • hospitals

name (text, birincil anahtar, 1–150 karakter), active (boolean, varsayılan true). Kayıt öncesi yalnız aktif satırlar okunur. Kurumları veritabanı yöneticisi ekler. Profil oluşturulurken capture_application seçimi doğrular ve adı expert_applications.institution alanına kopyalar. Onaydan sonra users.hospital aynı adı alır. [Kurulum](../supabase/README.md)