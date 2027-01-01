# E31 · Uzmanla konuşma • PatientMessagesScreen

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E12](E12_Hasta_Mesaj_Listesi.md), [E06](E06_Bildirimler_Alt_Paneli.md) veya [E07](E07_Hasta_Portali.md) Mesaj yaz üzerinden. Tam sayfa aç. Geri dönüşte panel sekmesini koru.

Kaynak bileşenler `lib/screens/patient/patient_messages_screen.dart`.

## Yerleşim
#EFF4FB zemin. #1658AC üst çubuk, beyaz geri oku ve beyaz %24 dairede 17 dp yarıçaplı kişi avatarı. 10 dp sonra uzman adı. İçerik kenarı 14 dp. Gün ayraçları 12 dp dikey aralıklı “Bugün” veya gün.ay.yıl.

En yeni altta. Kendi balonun sağda mavi, metin beyaz. Gelen solda beyaz, metin #192C48. Genişlik en fazla ekranın %78'i. İç boşluk 14/10/14/8. Köşe 17 dp, gönderen yönünde alt köşe 4 dp. Sen veya uzman adı, 1,35 satır yüksekliğinde içerik ve saat.

## Eylemler ve görsel durumlar
Beyaz sabit giriş satırında 12 dp boşluk. Açık mavi, 26 dp köşeli “Mesajınızı yazın…” en çok 4 satır. 8 dp sonra mavi Gönder. Boş metin gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” ve taslağı koru.

## Ölçü ve örnek durum
Örnekte sağdaki Sen balonu y570, soldaki Test A y660. Son mesaj ile giriş kutusu bitişik kalmaz. Alt beyaz panel y764 başlar. Kısa geçmişi ekranın altına yasla.

## Kabul testi
“Henüz mesaj yok.” ve “Mesajlar alınamadı. Tekrar dene” farklıdır. Okuma yalnız görünür konuşmada gerçekleşir. Tekrar deneme ikinci balon üretmez.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![14_Konusma](../Visual/14_Konusma.png)

### Flutter referansı · patient_messages_screen.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xffeff4fb),
    appBar: AppBar(
      backgroundColor: blue,
      foregroundColor: Colors.white,
      titleSpacing: 0,
      title: Row(
        children: [
          const CircleAvatar(
            radius: 17,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person_outline, color: Colors.white),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
            ),
          ),
        ],
      ),
    ),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: FutureBuilder<List<RecordData>>(
              future: history,
              builder: (context, s) {
                if (!s.hasData && s.connectionState != ConnectionState.done)
                  return const Center(child: CircularProgressIndicator());
                if (!s.hasData)
                  return Center(
                    child: TextButton(
                      onPressed: refresh,
                      child: const Text('Mesajlar alınamadı. Tekrar dene'),
                    ),
                  );
                final rows = s.requireData;
                if (rows.isEmpty)
                  return const Center(child: Text('Henüz mesaj yok.'));
                seen(rows);
                return ListView.builder(
                  controller: scroll,
                  reverse: true,
                  padding: const EdgeInsets.all(14),
                  itemCount: rows.length,
                  itemBuilder: (context, i) {
                    final m = rows[i];
                    final mine = m['sender_id'] != peer;
                    final time = DateTime.parse(m['sent_at']).toLocal();
                    final day =
                        i + 1 == rows.length ||
                        !DateUtils.isSameDay(
                          time,
                          DateTime.parse(rows[i + 1]['sent_at']).toLocal(),
                        );
                    final fg = mine ? Colors.white : const Color(0xff192c48);
                    return Column(
                      children: [
                        if (day)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            child: Text(
                              DateUtils.isSameDay(time, DateTime.now())
                                  ? 'Bugün'
                                  : '${time.day}.${time.month}.${time.year}',
                              style: const TextStyle(
                                color: Color(0xff556983),
                                fontSize: 12,
                              ),
                            ),
                          ),
                        Align(
                          alignment: mine
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 9),
                            padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.sizeOf(context).width * .78,
                            ),
                            decoration: BoxDecoration(
                              color: mine ? blue : Colors.white,
                              borderRadius: BorderRadius.circular(17).copyWith(
                                bottomLeft: Radius.circular(mine ? 17 : 4),
                                bottomRight: Radius.circular(mine ? 4 : 17),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mine ? 'Sen' : name,
                                  style: TextStyle(
                                    color: mine ? Colors.white70 : blue,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                SelectableText(
                                  m['content'],
                                  style: TextStyle(
                                    color: fg,
                                    fontSize: 16,
                                    height: 1.35,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  TimeOfDay.fromDateTime(time).format(context),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: mine
                                        ? Colors.white70
                                        : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
          Material(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: input,
                      enabled: !busy,
                      minLines: 1,
                      maxLines: 4,
                      onChanged: (_) => key = null,
                      decoration: InputDecoration(
                        hintText: 'Mesajınızı yazın…',
                        filled: true,
                        fillColor: const Color(0xffeff4fb),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(26),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    style: IconButton.styleFrom(backgroundColor: blue),
                    tooltip: 'Gönder',
                    onPressed: busy ? null : send,
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
```
