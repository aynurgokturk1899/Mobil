# D01 · Yeni öğün

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 Yeni öğün eylemi. MealPlanForm row null.

## Yerleşim
56 dp #14532D üst çubuk, beyaz geri ve “Yeni öğün”. Kaydırılan form 20 dp paylı. Deneme titleLarge. 20 dp sonra y124 Gün, ardından sırasıyla y196 Öğün adı, y268 Porsiyon, y340 Saat aralığı (isteğe bağlı). Alanlar x20 ve 350 dp genişlikte. Gün dışında beyaz dolgu, köşe 14, etiket daima üstte. Önerili alanlarda “Seçin veya yazın” ve sağ ok aşağı.

## İçerik ve durum
24 dp sonra yeşil restaurant simgesi, 10 dp aralık, 17 sp kalın “Bu öğünde ne yenilecek?”. y460 Yemek listesi alanı en az dört satır. Altında “Her yiyeceği miktarıyla ayrı satıra yazın. Hasta bu listeyi öğün kartında görecek.”. y640 Kalori (isteğe bağlı), “Örn. 350”. 20 dp sonra #087D49 tam genişlikte Kaydet, y720. Düğme form ile kaydırılır.

## Kabul
Kaydederken “Kaydediliyor…” ve kilitli form. Başarıda E20'ye dön. Hata metni “Öğün kaydedilemedi. Bağlantınızı ve danışan onayını kontrol edin.”. Örnek yiyecek ipuçlarını gerçek kayıt olarak gönderme.

## Görsel referans

![06_Yeni_Ogun](../Visual/06_Yeni_Ogun.png)

![11_Dolu_Form](../Visual/11_Dolu_Form.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(widget.row == null ? 'Yeni öğün' : 'Öğünü düzenle'),
      backgroundColor: const Color(0xff14532d),
      foregroundColor: Colors.white,
    ),
    body: SafeArea(
      child: Form(
        key: form,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.patient['username'],
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<int>(
                initialValue: day,
                decoration: const InputDecoration(
                  labelText: 'Gün',
                  border: OutlineInputBorder(),
                ),
                items: [
                  for (final e in planDays.indexed)
                    DropdownMenuItem(value: e.$1, child: Text(e.$2)),
                ],
                onChanged: busy ? null : (v) => day = v ?? 0,
              ),
              for (final e in fields.entries) ...[
                if (e.key == 'description')
                  const Padding(
                    padding: EdgeInsets.only(top: 24),
                    child: Row(
                      children: [
                        Icon(Icons.restaurant, color: Color(0xff14532d)),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Bu öğünde ne yenilecek?',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xff14532d),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                input(e.key, e.value),
              ],
              if (error != null)
                Text(
                  error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: busy ? null : save,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xff087d49),
                ),
                child: Text(busy ? 'Kaydediliyor…' : 'Kaydet'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
```
