# Bugünkü plan kartları

Ana sayfada haftalık şeridi kullanma. Uzmanlardan sonra önce ilaç, sonra beslenme. Her dış kart beyaz, elevation 0, üst marj 14 ve iç pay 14. Başlıkta schedule veya eco_outlined, 8 dp sonra 17 sp kalın #104F4B metin. Aşağıdaki sağa dayalı bağlantıya dokunmak ilgili sekmeyi açar. Başlık ve bağlantıyı aynı satıra sıkıştırma.

Satırda ad 600 kalınlık, saat vurgu renginde kalın, altında doz veya porsiyon. Dolu açıklama varsa Yemek listesi başlığından önce 8, sonra 3 dp. Kalori varsa son satır kcal. İlaç saatini HH:mm göster. Günlük işaret takvimle aynı kaydı değiştirmeli.


### Flutter referansı · patient_schedule.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) {
    final color = medication
        ? const Color(0xff1665a7)
        : const Color(0xff107841);
    final plans = medication ? data.meds : data.meals;
    if (!summary) {
      return _Week(
        key: ValueKey((medication, localDay(today))),
        schedule: this,
        color: color,
      );
    }
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(top: 14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(
                  medication ? Icons.schedule : Icons.eco_outlined,
                  color: color,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    medication
                        ? 'Bugünkü İlaçlarınız'
                        : 'Bugünkü Beslenme Planı',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Color(0xff104f4b),
                    ),
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: expand,
                child: Text(medication ? 'Tüm Çizelge →' : 'Haftalık Menü →'),
              ),
            ),
            if (!plans.any((p) => scheduledOn(p, today)))
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  medication ? 'Planlı ilaç yok.' : 'Planlı öğün yok.',
                ),
              ),
            for (final p in plans.where((p) => scheduledOn(p, today)))
              item(p, today, color),
          ],
        ),
      ),
    );
  }

```
