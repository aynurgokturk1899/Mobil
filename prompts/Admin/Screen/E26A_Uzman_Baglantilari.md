# AD-E26A · Hasta satırı ve uzman durumları

## Amaç

Hasta ile ilişkili tüm uzmanları aynı satır grubunda topla. Doğrulanmış ve bekleyen ilişkileri ayır.

## Bağlam

[Yönetici rehberi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Oturum](../Security/Authentication.md) · [Yetki](../Security/Authorization.md) · [İş kuralları](../Layers/Domain.md) · [Veri](../Layers/Persistence.md) · [Sunum](../Layers/Presentation.md) · [Modül](../Modules/Hasta_Dizini.md)

## Promptlar

### P-AD-E26A.1 · Giriş ve kapsam

Hasta ile ilişkili tüm uzmanları aynı satır grubunda topla. Doğrulanmış ve bekleyen ilişkileri ayır. Bu görünümü patient_directory.dart içinde mevcut yönetici oturumuna bağla. [Örnek verileri](../Quality/01_Ornek_Veriler.md) yalnız doğrulama sırasında kullan.

### P-AD-E26A.2 · Yerleşim

Üç satırlı liste öğesinde üstte hasta adı, altında Doktor ve Diyetisyen etiketleri olsun. İsimle durum arasına orta nokta koy. Aynı roldeki uzmanları virgülle ayır. Hasta satırlarını tam genişlikte ince çizgiyle böl.

### P-AD-E26A.3 · Etkileşim

Uzman yoksa ilgili alanı Atanmamış göster. Her bağlantının kendi onay değerinden Onaylı veya Onay bekliyor üret. Uzun adlar sarılabilsin. Yöneticiye hasta adına karar verme eylemi sunma.

### P-AD-E26A.4 · Görsel doğrulama

390 × 844 dp boyutunda [referans 07](../Visual/07_Hastalar.png) ile aynı durumu aç. İpek için Deniz onaylı, Ada beklemededir. 320 dp genişlikte metin ölçeğini 1,3 yaparak uzun satırları ve erişilebilirliği ayrıca sına.

![Hasta satırı ve uzman durumları](../Visual/07_Hastalar.png)

## Kabul kriterleri

- [ ] AC-AD-E26A.1 · İpek için Deniz onaylı, Ada beklemededir.
- [ ] AC-AD-E26A.2 · Can için her iki alanda Atanmamış görünür.
- [ ] AC-AD-E26A.3 · Birden çok doktor varsa hiçbiri kaybolmaz.

## Kapsam dışı

Hasta düzenleme, uzman atama ve konuşma içeriği.

## Çıktılar

[Ekran](../../../lib/screens/admin/patient_directory.dart) · [Veri deposu](../../../lib/repositories/admin_repository.dart) · [İlgili test dosyası](../../../test/shared_care_test.dart) · [Görsel karşılaştırma](../Quality/02_Karsilastirma.md)
