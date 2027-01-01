# E35 · Kelime seçimi

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Üstte Tur 1/6 · 0 puan örneğindeki gibi bir tabanlı turu göster. Çizer kendi sırasını, diğerleri çizerin adını görür. Önceki turun tek satırlık sonucunu sonraki seçimde göster. Çizerde kalem simgesi ve üç kelime düğmesi, diğerlerinde kum saati ve bekleme açıklaması kullan. İlk seçeneği turuncu vurgula. Başka kelimeler puanı ve sırayı değiştirmez. Süre ancak seçimle başlar. Alıştırmada diğer oyunculara ait bilgileri gizle.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Kelime seçimi](../Visual/08_Kelime.png)

## game_room_screen.dart referansı


```dart
    if (!g.playing) {
      return centerList([
        if (!g.solo) ...[
          Text(
            g.drawer ? 'Çizim sırası sende' : 'Çizen • ${g.players[g.artist]}',
            textAlign: TextAlign.center,
            style: const TextStyle(color: _gold),
          ),
          const SizedBox(height: 12),
        ],
        if (g.results.isNotEmpty) ...[
          Text(
            g.results.first,
            style: const TextStyle(color: _gold, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
        ],
        Icon(
          g.drawer ? Icons.draw_rounded : Icons.hourglass_top_rounded,
          color: _gold,
          size: 52,
        ),
        const SizedBox(height: 12),
        Text(
          g.drawer ? 'Ne çizmek istersin?' : 'Arkadaşın kelime seçiyor…',
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 23),
        ),
        const SizedBox(height: 12),
        Text(
          g.solo
              ? '60 saniyede çizimini tamamla.'
              : g.drawer
              ? 'Sen çiz, diğerleri bilsin. 60 saniyeniz var.'
              : 'Çizimi izleyip kelimeyi tahmin et.',
          style: const TextStyle(color: _soft),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),
        for (final w in g.options)
          action(
            w,
            Icons.edit_outlined,
            () => g.begin(w),
            primary: w == g.options.first,
          ),
        if (g.drawer)
          TextButton(onPressed: g.choose, child: const Text('Başka kelimeler')),
      ]);
    }
    return board(g);
  }
```
