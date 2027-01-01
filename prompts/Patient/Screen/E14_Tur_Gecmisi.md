# E14 · Tur geçmişi

[Oyun kuralları](../Modules/Cizim_Oyunu.md) · [Doğrulama](../Quality/03_Oyun.md)

## Uygulama görevi

Üstteki geçmiş ikonundan sürükleme tutamaçlı SafeArea alt panelini aç. Tur geçmişi başlığını 21 sp kalın, Bu oturumdaki sonuçlar yazısını ikincil renkte göster. Son tamamlanan tur en üsttedir. Açık oyunun sonuçlarını önceki yerel sonuçlarla birleştir. Aktif kelimeyi gizle. Boşsa Henüz tamamlanan tur yok. metnini yaz. Kapatıp açmak satırları çoğaltmamalı. E37'nin kronolojik sırasını burada ters çevir.

## Flutter görünümü

390 × 844 dp, DPR 1 ve metin ölçeği 1 ile karşılaştır. E13 içindeki tema ve ortak bileşenleri kullan. Küçük ekranda içeriği kaydırılabilir tut.

![Tur geçmişi](../Visual/11_Gecmis.png)

## game_room_screen.dart referansı


```dart
  void leave() {
    final g = game!;
    history.insertAll(0, g.results);
    g.dispose();
    guess.clear();
    previous = 0;
    setState(() => game = null);
  }

  @override
  void dispose() {
    game?.dispose();
    nickname.dispose();
    code.dispose();
    guess.dispose();
    super.dispose();
  }

  void showResults() {
    final entries = [...?game?.results, ...history];
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          children: [
            const Text(
              'Tur geçmişi',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Bu oturumdaki sonuçlar',
              style: TextStyle(color: _soft),
            ),
            if (entries.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Text('Henüz tamamlanan tur yok.'),
              ),
            for (final entry in entries)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.emoji_events_outlined, color: _gold),
                title: Text(entry),
              ),
          ],
        ),
      ),
    );
  }
```
