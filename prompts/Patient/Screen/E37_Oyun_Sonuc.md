# E37 · Oyun sonu

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Son tur tamamlanınca üst başlığı Sonuçlar yap. Ortada altın kupa, Oyun bitti, tur sayısı ve takım puanı göster. İlk tur en üstte olacak şekilde her cevabı ve sonucunu sırala. Puan tablosu, kazanan sıralaması veya otomatik yeni tur ekleme. Ana menü odayı bırakır ve E13'e döner. Örnekte üç kişi, altı tur, beş doğru ve 50 puan vardır. Sonuçları E14 üzerinden de doğrula.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Oyun sonu](../Visual/18_Sonuc.png)

## game_room_screen.dart referansı


```dart
    if (g.ended) {
      return centerList([
        const Icon(Icons.emoji_events_rounded, color: _gold, size: 60),
        const Text(
          'Oyun bitti',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          '${g.total} tur • ${g.score} takım puanı',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        for (final result in g.results.reversed)
          Padding(padding: const EdgeInsets.all(6), child: Text(result)),
        action('Ana menü', Icons.home_rounded, leave, primary: true),
      ]);
    }
```
