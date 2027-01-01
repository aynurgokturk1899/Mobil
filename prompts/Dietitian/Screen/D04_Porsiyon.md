# D04 · Porsiyon önerileri

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/meal_plan_form.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. D01 veya D06 Porsiyon alanı sağındaki ok.

## Yerleşim
Sağa hizalanan sekiz satırlık öneri menüsü. Arkadaki formun konumu değişmez. Elle metin girişi korunur.

## İçerik ve durum
Sırayı ve işaretleri koru. ½ porsiyon, 1 porsiyon, 1,5 porsiyon, 2 porsiyon, 1 kase, 1 tabak, 1 adet, 1 dilim.

## Kabul
1 porsiyon seç. Ardından elle değiştir. Kaydedilen değer son yazılan metin olmalı. Boş porsiyon kabul edilmez.

## Görsel referans

![09_Porsiyon](../Visual/09_Porsiyon.png)

### Flutter referansı · meal_plan_form.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
    'portion': [
      '½ porsiyon',
      '1 porsiyon',
      '1,5 porsiyon',
      '2 porsiyon',
      '1 kase',
      '1 tabak',
      '1 adet',
      '1 dilim',
    ],
```
