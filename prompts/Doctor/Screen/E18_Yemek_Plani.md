# E18 · Hastanın yemek planı

**Amaç** — Doktor · Hastanın yemek planı görünümünü aşağıdaki durumlarla birlikte uygula.

**Bağlam** — [Rol](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Örnek veri](../Quality/01_Ornek_Veriler.md) · [Modül](../Modules/Planlar.md)

## Promptlar

### P-DR-E18.1 · Giriş ve kapsam

`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E16B veya E23 Yemek Planı eylemi.

### P-DR-E18.2 · Yerleşim ve görsel hiyerarşi

Üstte açık yüzey, geri oku, hasta adı ve yenileme. İkinci satırdaki başlık tekil “Yemek Planı”. Sağda ekleme düğmesi bulunmaz.

### P-DR-E18.3 · Etkileşim ve durum değişimi

Kartta Kahvaltı başlığı, “Her gün · 1 porsiyon”, “07:00 – 09:00”, Test satırı 1 ve Test satırı 2, “350 kcal”. Dolu açıklama satır sonlarını koru. Boş alanlara null yazma.

Yenileme sırasında seçili kişiyi koru. Veri alınamadığında “Yüklenemedi. Tekrar dene”, boş listede “Aktif plan yok.” göster. Liste çevresinde 12 dp bırak. Başka uzmana ait planı görüntülerken kayıt değiştirme düğmelerini gizle.

### P-DR-E18.4 · Görsel doğrulama

390 × 844 dp, piksel oranı 1, yazı ölçeği 1 ve sıfır sistem boşluğuyla karşılaştır. Renk kontrol noktalarını ilgili referans görselden al. Koordinatlar sol üstten sağa ve aşağı ölçülür. Üretim yerleşimini sabit koordinatlara bağlama.

#### DR-E18-V16 · Yemek Planı

Deneme için Kahvaltı, Her gün, 1 porsiyon, 07:00 – 09:00, iki ayrı satır ve 350 kcal göster.

Renk kontrolü — (10, 330) → #F4FBF8 · (316, 160) → #EFF5F2

![Yemek Planı](../Visual/16_Yemek_Plani.png)

## Kabul kriterleri

- [ ] **AC-DR-E18-V16** Düzenle, Arşivle ve Yeni öğün görünmemeli.
- [ ] **AC-DR-E18-İşlev** Ekleme, düzenleme, arşivleme ve tamamlanma kutusu yoktur. Güncelleme yalnız listeyi yeniden çeker. Boş liste ve erişim hatasını ayır.
- [ ] **AC-DR-E18-Ölçü** Referans boyutunda ana yüzeyler en fazla 2 dp sapmalı. 320 dp genişlik ve 1,3 yazı ölçeğinde metin veya eylem ekran dışında kalmamalı.

## Kapsam dışı

Diğer rollerin yetkilerini, veri şemasını ve ortak gezinme sırasını değiştirme.

## Çıktılar

‘lib/screens/expert/clinician_patient_page.dart’ üzerinde ilgili görünümü tamamla. Her kabul maddesi için gözlenen davranışı, ekran görüntüsünü ve geçti, kaldı veya denenmedi sonucunu bildir.
