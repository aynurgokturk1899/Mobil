# Uzman kartları

Sorumlu Doktor solda, Sorumlu Diyetisyen sağda. İki eşit genişlik, üst kenarları aynı hizada, yükseklik içeriğe bağlı. 390 dp örneğinde x=16 ve 200, genişlik 174. İç pay 14, sol kenarlık 3, köşe 18. Doktor simgesi medical_services_outlined, diyetisyen eco_outlined. Simge ile 13 sp w600 etiket arasında 8 dp, 17 sp kalın unvanlı ad öncesinde 6 dp. Hastane 13 sp. Onaylıda ortalı Mesaj yaz, bekleyende sade metin. Birden çok uzman varsa kart içinde tekrarla. Boş rolde kartı gizleme.

Kabul için bağlantısız, bekleyen ve onaylı durumları ayrı dene. Kullanılabilir genişlik 310 dp altına indiğinde satır yerine sütun kullan.


### Flutter referansı · patient_dashboard.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget specialist(bool doctor, List<RecordData> team) {
    final color = doctor ? const Color(0xff1d55af) : const Color(0xff15703b);
    final experts = team.where(
      (e) => e['role'] == (doctor ? 'DOCTOR' : 'DIETITIAN'),
    );
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: doctor ? const Color(0xffe5efff) : const Color(0xffdff9e9),
        borderRadius: BorderRadius.circular(18),
        border: Border(left: BorderSide(color: color, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(
            doctor ? Icons.medical_services_outlined : Icons.eco_outlined,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            doctor ? 'Sorumlu Doktor' : 'Sorumlu Diyetisyen',
            style: TextStyle(
              fontSize: 13,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (experts.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text('Bağlantı yok'),
            ),
          for (final e in experts) ...[
            const SizedBox(height: 6),
            Text(
              '${doctor ? "Dr." : "Dyt."} ${e['username']}',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            if (e['hospital'] != null)
              Text(e['hospital'], style: const TextStyle(fontSize: 13)),
            if (e['approved'] == true)
              Align(
                child: TextButton(
                  onPressed: () => chat(e),
                  child: const Text('Mesaj yaz'),
                ),
              )
            else
              const Text('Onay bekliyor'),
          ],
        ],
      ),
    );
  }
```
