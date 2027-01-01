# E33 · Sohbetler • _Archive

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E32](E32_GokturkAI.md) → Sohbetler. Geri oku veya seçimle önceki ekrana dön.

Kaynak bileşenler `lib/screens/patient/gokturk_chat.dart`.

## Yerleşim
Aynı koyu tema. “Sohbetler” çubuğunun altında 14 dp boşluk, arama simgeli dolgulu “Sohbetlerde ara” alanı. Liste yan boşluğu 14 dp.

Boş olmayan grupları Favoriler, Bugün, Dün, Daha önce sırasıyla göster. Favori bir kez görünür. Satırda ilk sorudan tek satırlık başlık, gün.ay.yıl ve yanıt sayısı.

## Eylemler ve görsel durumlar
Arama değiştikçe filtrele. Türkçe büyük İ ve I dönüşümünü uygula. Seçim ilgili konuşmayı açar. Silme onayı sohbet sayfasında “Sohbet silinsin mi?”, “Bu konuşma cihazdan kalıcı olarak silinecek.”, Vazgeç ve Sil.

## Ölçü ve örnek durum
Arama alanı x14 y70, genişlik 362, yükseklik 56. Boşluk açıklaması altında yatay ortalıdır. Satır alt bilgisi gün.ay.yıl · yanıt sayısı biçiminde.

## Kabul testi
Boş arşiv “Henüz kaydedilmiş sohbet yok.”. Eşleşmeyen arama “Eşleşen sohbet yok.”. Silmeyi iptal etmek konuşmayı korur.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![10_Arsiv](../Visual/10_Arsiv.png)

### Flutter referansı · gokturk_chat.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final groups = <String, List<Conversation>>{
      'Favoriler': [],
      'Bugün': [],
      'Dün': [],
      'Daha önce': [],
    };
    for (final t in widget.threads) {
      if (!t.turns.any((pair) => pair.any((s) => fold(s).contains(query))))
        continue;
      final group = t.star
          ? 'Favoriler'
          : DateUtils.isSameDay(now, t.date)
          ? 'Bugün'
          : DateUtils.isSameDay(
              DateTime(now.year, now.month, now.day - 1),
              t.date,
            )
          ? 'Dün'
          : 'Daha önce';
      groups[group]!.add(t);
    }
    return Theme(
      data: _theme,
      child: Scaffold(
        appBar: AppBar(title: const Text('Sohbetler')),
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: TextField(
                  onChanged: (s) => setState(() => query = fold(s.trim())),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Sohbetlerde ara',
                    filled: true,
                    fillColor: panel,
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  children: [
                    if (groups.values.every((g) => g.isEmpty))
                      Center(
                        child: Text(
                          query.isEmpty
                              ? 'Henüz kaydedilmiş sohbet yok.'
                              : 'Eşleşen sohbet yok.',
                        ),
                      ),
                    for (final group in groups.entries)
                      if (group.value.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            group.key,
                            style: const TextStyle(
                              color: mint,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        for (final t in group.value)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              t.star ? Icons.star : Icons.chat_bubble_outline,
                              color: t.star ? mint : muted,
                              size: 20,
                            ),
                            title: Text(
                              t.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              '${t.date.day}.${t.date.month}.${t.date.year}  ·  ${t.turns.length} yanıt',
                            ),
                            trailing: const Icon(Icons.chevron_right),
                            onTap: () => Navigator.pop(context, t),
                          ),
                      ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
```
