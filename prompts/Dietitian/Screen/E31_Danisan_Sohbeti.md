# E31 · Danışanla konuşma

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/patient/patient_messages_screen.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E06, E23 veya E24. Rol diyetisyen olsa da aynı PatientMessagesScreen kullanılır.

## Yerleşim
#EFF4FB arka plan, #1658AC üst çubuk, geri, 17 dp yarıçaplı kişi avatarı ve 10 dp sonra danışan adı. Alt gezinme yok. Liste 14 dp iç paylı, son mesaj altta. Gün ayıracı Bugün veya gün.ay.yıl.

## İçerik ve durum
Sen balonu sağda #1658AC üzerine beyaz. Gelen solda beyaz üzerine #192C48. Maksimum genişlik %78, iç pay 14/10/14/8, köşe 17, gönderen yönünde alt köşe 4. Gönderen, içerik ve saat ayrı satırlar. Altta 12 dp paylı beyaz şerit, 26 dp yuvarlak “Mesajınızı yazın…” en fazla 4 satır, 8 dp sonra mavi Gönder.

## Kabul
Boş mesaj gönderme. Hata “Mesaj gönderilemedi. Tekrar dene.” taslağı korur. Açılan kişinin rozeti düşer. Geri aynı sekmeyi yeniler.

## Görsel referans

![18_Sohbet](../Visual/18_Sohbet.png)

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
