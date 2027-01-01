# Gelen kutusu ve konuşma

Gelen son 200 mesajı id azalan sırada al. Her gönderen için en yeni mesajı kullan. Okunmamış sayısı son görülen id'den büyük satırların sayısı. Yeni oturumda eski hastanın rozetini kullanma. Mesaj listesindeki saat cihazın yerel biçiminde, eski tarih gün.ay biçiminde. Aynı konuşma hem zil hem kişi kartından açılır. Yeni mesaj eklenince listeyi yenile. Görünür sohbetin karşı tarafı dışındaki satırları okundu sayma.

Sohbet sorgusu iki yönü kapsar. sent_at ve id azalan sıralama ile ters liste kullan. Aynı yazmayı yeniden denerken client_id korunsun. Sunucu hatası halinde taslağı temizleme.


### Flutter referansı · message_inbox.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
class ConversationPreview extends StatelessWidget {
  const ConversationPreview(this.inbox, this.person, this.open, {super.key});
  final Inbox inbox;
  final RecordData person;
  final VoidCallback open;
  @override
  Widget build(BuildContext context) {
    final id = person['id'];
    final row = inbox.latest(id);
    final n = inbox.count(id);
    final doctor = person['role'] == 'DOCTOR';
    final tint = doctor ? const Color(0xff1658ac) : const Color(0xff10765b);
    final time = row == null ? null : DateTime.parse(row['sent_at']).toLocal();
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: tint.withAlpha(24),
          child: Icon(
            doctor ? Icons.medical_services_outlined : Icons.eco_outlined,
            color: tint,
          ),
        ),
        title: Text(
          person['username'],
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontWeight: n > 0 ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        subtitle: Text(
          row?['content'] ?? (doctor ? 'Doktor' : 'Diyetisyen'),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: n > 0 ? tint : Colors.black54),
        ),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (time != null)
              Text(
                DateUtils.isSameDay(time, DateTime.now())
                    ? TimeOfDay.fromDateTime(time).format(context)
                    : '${time.day}.${time.month}',
                style: const TextStyle(fontSize: 11),
              ),
            if (n > 0)
              Badge(label: Text('$n'))
            else
              const Icon(Icons.chevron_right, size: 18),
          ],
        ),
        onTap: open,
      ),
    );
  }
}
```
