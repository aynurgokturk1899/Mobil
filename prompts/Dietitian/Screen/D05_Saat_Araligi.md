# D05 · Saat aralığı önerileri

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 içinde “Saat aralığı (isteğe bağlı) seç”.

## Yerleşim
Dolgulu girişin sağında aşağı ok. PopupMenuButton ile altı satır aç. Saat seçici diyaloğu veya ikinci bitiş alanı ekleme.

## İçerik ve durum
07:00 – 09:00, 10:00 – 11:00, 12:00 – 14:00, 15:00 – 16:00, 18:00 – 20:00, 21:00 – 22:00. Uzun çizgi ve boşlukları koru.

## Kabul
Öneri veya yazılmış metin gönderilebilir. Boş bırakılırsa null yazılır ve E20'de saat satırı oluşmaz.

## Görsel referans

![10_Saat](../Visual/10_Saat.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
    'time_range': [
      '07:00 – 09:00',
      '10:00 – 11:00',
      '12:00 – 14:00',
      '15:00 – 16:00',
      '18:00 – 20:00',
      '21:00 – 22:00',
    ],
  };
```
