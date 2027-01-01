# D03 · Öğün adı önerileri

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 ve D06 içinde “Öğün adı seç” okuna dokun.

## Yerleşim
Alan içindeki #14532D expand_more simgesi PopupMenuButton açar. Örnek menü sağa dayalı x200 y197. Material menü kullan. Alt sayfa veya tam ekran gösterme.

## İçerik ve durum
Kahvaltı, Sabah ara öğünü, Öğle yemeği, İkindi ara öğünü, Akşam yemeği, Gece ara öğünü seçeneklerini sırayla sun. Seçim ilgili controller metnini değiştirir.

## Kabul
Kahvaltı seçimi diğer alanları doldurmaz. Elle yazılabilmeli. Boş veya sadece boşlukla Kaydet işlemi D08 sonucunu verir.

## Görsel referans

![08_Ogun_Adi](../Visual/08_Ogun_Adi.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  static const choices = {
    'meal_name': [
      'Kahvaltı',
      'Sabah ara öğünü',
      'Öğle yemeği',
      'İkindi ara öğünü',
      'Akşam yemeği',
      'Gece ara öğünü',
    ],
```
