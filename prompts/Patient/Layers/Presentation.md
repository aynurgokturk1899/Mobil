# Sunum katmanı • Dosya ve bileşen ayrımı

PatientDashboard ekranı portal iskeleti, sekmeler ve kartları yönetir. patient_profile.dart ana dosyanın part parçasıdır. PatientSchedule hem küçük özeti hem _Week görünümünü üretir. İlaç ve yemek satırları aynı yerleşimi paylaşır. Konuşma önizlemesi ve bildirim paneli message_inbox.dart içindedir.

## Haftalık şerit
Beyaz kart 20 dp köşe, sol/üst/sağ/alt iç pay 10/16/10/14. Renkli simge dairesi ile metin arasında 10 dp. Başlık 19 sp kalın #104F4B, tarih #526865. Sağdaki Bugün yalnız başka gün seçildiğinde görünür. 16 dp boşluk, yatay kaydırılan Pzt Sal Çar Per Cum Cmt Paz. Her kutu genişliği (iç genişlik / 7) değerini 38–100 dp arasında sınırla. Yatay marj 1, dikey iç boşluk 9, köşe 14. Gün 12 sp, 4 dp boşluk, sayı 17 sp, 5 dp boşluk, 3 dp yarıçaplı işaret. Plan yoksa saydam. Seçili hücre renkli ve beyaz yazılı. Seçili olmayan bugün beyaz üzerine vurgu %9. Diğerleri beyaz ve #274743 yazı. 12 dp sonra açıklama 12 sp.

Karttan 20 dp sonra durum 17 sp kalın. Bugünde 10 dp boşluk, 7 dp kalınlık ve 8 dp köşeli ilerleme, 10 dp sonra açıklama. 12 dp sonra kayıtlar. Gün boşsa ilerleme yerine 18 yatay ve 32 dikey boşluklu beyaz kart. Aktif günün satırında işaret sağda. Başka günlerde saat ve detaylar görünür, kutucuk yoktur.


### Flutter referansı · patient_schedule.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget item(RecordData p, DateTime date, Color color) {
    final id = p['id'] as int;
    final done = data.completed.contains(PatientData.key(medication, id, date));
    final details = medication ? medicationDetails(p) : mealDetails(p);
    final title = Text(
      p[medication ? 'medication_name' : 'meal_name'],
      style: const TextStyle(fontWeight: FontWeight.w600),
    );
    final time = details[1]?.toString() ?? '';
    final subtitle = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (time.isNotEmpty)
          Text(
            time,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        if (details.first != null)
          Text('${medication ? "Doz" : "Porsiyon"}: ${details.first}'),
        if (!medication &&
            (p['description']?.toString().trim().isNotEmpty ?? false))
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 3),
            child: Text(
              'Yemek listesi',
              style: TextStyle(fontWeight: FontWeight.bold, color: color),
            ),
          ),
        for (final note in details.skip(2).whereType<String>())
          if (note.trim().isNotEmpty) Text(note),
      ],
    );
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 6),

      color: summary ? color.withValues(alpha: .055) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: DateUtils.isSameDay(today, date)
          ? CheckboxListTile(
              value: done,
              activeColor: color,
              title: title,
              subtitle: subtitle,
              onChanged: saving
                  ? null
                  : (v) => onMark(medication, id, v == true),
            )
          : ListTile(title: title, subtitle: subtitle),
    );
  }
}
```
