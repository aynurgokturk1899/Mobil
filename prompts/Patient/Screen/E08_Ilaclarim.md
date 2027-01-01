# E08 · İlaçlarım • PatientSchedule

[Hasta paketi](../README.md) · [Görünüm](../Rules/01_Gorunum.md) · [Ortak bileşenler](../Layers/Presentation.md)

## Görev ve giriş
Mevcut Flutter görünümünü yeniden üret. [E07](E07_Hasta_Portali.md) ikinci sekme veya “Tüm Çizelge →”. Aynı portal çerçevesini kullan.

Kaynak bileşenler `lib/screens/patient/patient_schedule.dart`.

## Yerleşim
Mavi #1665A7 vurgu. Beyaz tarih kartında “İlaçlarım”, gün, Türkçe ay ve yıl. Pzt–Paz yedi eşit gün hücresi, altında ayın günü. Seçili zemini mavi, yazısı beyaz yap. Plan günlerinin altına nokta koy.

Başlangıç bugündür. Diğer günlerde “Bugün” dönüşü sun. “●  Plan olan günler” açıklaması. Bugünde “Bugün · {tamamlanan} / {toplam} tamamlandı”, ilerleme ve “Aldığınız ilaçları işaretleyin.”. Diğer günlerde gün adı ve ilaç sayısı.

## Eylemler ve görsel durumlar
14 dp köşeli kartlar, altta 6 dp aralık. Ad, Doz, saat ve varsa talimat. Bugünde CheckboxListTile, diğer günlerde salt okunur liste. Yazma bitene kadar yinelenen dokunuşu engelle.

## Ölçü ve örnek durum
Örnek kontrol sırası Per 31 → Plan A kutusu → 1 / 1 → Pzt 28 → Bugün. Pazartesi “Pazartesi · 1 ilaç” görünür. Mavi ilerleme ve işaret kaybolur. Bugüne dönünce seçili durum korunur.

## Kabul testi
Özette “Planlı ilaç yok.”. Tüm hafta boşsa “Doktorunuzun eklediği ilaçlar burada görünecek.”. Yalnız seçili gün boşsa “Planları görmek için noktalı bir gün seçin.”. Yazma hatasında önceki işareti koru.

390 × 844 dp örneğiyle karşılaştır. Sonra 320 dp genişlikte ve 1,3 yazı ölçeğinde dene. Yatay taşma, erişilemeyen eylem veya içeriği örten alt çubuk bırakma.

## Görsel referans

![03_Ilaclarim](../Visual/03_Ilaclarim.png)

![15_Isaretli](../Visual/15_Isaretli.png)

![16_Diger_Gun](../Visual/16_Diger_Gun.png)

### Flutter referansı · patient_schedule.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) {
    final schedule = widget.schedule;
    final med = schedule.medication;
    final color = widget.color;
    final today = schedule.today;
    final days = List.generate(
      7,
      (i) =>
          DateTime(today.year, today.month, today.day - today.weekday + 1 + i),
    );
    final plans = med ? schedule.data.meds : schedule.data.meals;
    final week = [
      for (final day in days) plans.where((p) => scheduledOn(p, day)).toList(),
    ];
    final day = days[selected];
    final current = DateUtils.isSameDay(today, day);
    final entries = week[selected];
    final done = entries
        .where(
          (p) => schedule.data.completed.contains(
            PatientData.key(med, p['id'], day),
          ),
        )
        .length;
    final icon = med ? Icons.medication_outlined : Icons.restaurant;
    final noun = med ? 'ilaç' : 'öğün';
    final emptyWeek = week.every((list) => list.isEmpty);
    final tint = Color.alphaBlend(color.withValues(alpha: .09), Colors.white);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(10, 16, 10, 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: tint,
                    foregroundColor: color,
                    child: Icon(icon),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          med ? 'İlaçlarım' : 'Yemek Çizelgem',
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff104f4b),
                          ),
                        ),
                        Text(
                          '${day.day} ${months[day.month - 1]} ${day.year}',
                          style: const TextStyle(color: Color(0xff526865)),
                        ),
                      ],
                    ),
                  ),
                  if (!current)
                    TextButton(
                      onPressed: () =>
                          setState(() => selected = today.weekday - 1),
                      child: const Text('Bugün'),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              LayoutBuilder(
                builder: (context, box) {
                  final width = (box.maxWidth / 7)
                      .clamp(38.0, 100.0)
                      .toDouble();
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (int i = 0; i < 7; i++)
                          SizedBox(
                            width: width,
                            child: Semantics(
                              button: true,
                              selected: selected == i,
                              label:
                                  '${planDays[i + 1]}, ${days[i].day} ${months[days[i].month - 1]}, ${week[i].length} $noun',
                              child: InkWell(
                                onTap: () => setState(() => selected = i),
                                child: ExcludeSemantics(
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 1,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 9,
                                    ),
                                    decoration: BoxDecoration(
                                      color: selected == i
                                          ? color
                                          : i == today.weekday - 1
                                          ? tint
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: DefaultTextStyle(
                                      style: TextStyle(
                                        color: selected == i
                                            ? Colors.white
                                            : const Color(0xff274743),
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            labels[i],
                                            style: const TextStyle(
                                              fontSize: 12,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${days[i].day}',
                                            style: const TextStyle(
                                              fontSize: 17,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          CircleAvatar(
                                            radius: 3,
                                            backgroundColor: week[i].isEmpty
                                                ? Colors.transparent
                                                : selected == i
                                                ? Colors.white
                                                : color,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
              if (!emptyWeek)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    '●  Plan olan günler',
                    style: TextStyle(color: color, fontSize: 12),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (entries.isEmpty)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 32),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: tint,
                  child: Icon(icon, size: 32, color: color),
                ),
                const SizedBox(height: 16),
                Text(
                  '${emptyWeek
                      ? "Bu hafta"
                      : current
                      ? "Bugün"
                      : planDays[day.weekday]} için planlı $noun yok',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Color(0xff104f4b),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  emptyWeek
                      ? (med
                            ? 'Doktorunuzun eklediği ilaçlar burada görünecek.'
                            : 'Diyetisyeninizin eklediği öğünler burada görünecek.')
                      : 'Planları görmek için noktalı bir gün seçin.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xff526865),
                    height: 1.45,
                  ),
                ),
              ],
            ),
          )
        else ...[
          Text(
            current
                ? 'Bugün · $done / ${entries.length} tamamlandı'
                : '${planDays[day.weekday]} · ${entries.length} $noun',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: color,
            ),
          ),
          if (current) ...[
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: done / entries.length,
              color: color,
              backgroundColor: tint,
              minHeight: 7,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 10),
            Text(
              med
                  ? 'Aldığınız ilaçları işaretleyin.'
                  : 'Tamamladığınız öğünleri işaretleyin.',
            ),
          ],
          const SizedBox(height: 12),
          for (final p in entries) schedule.item(p, day, color),
        ],
      ],
    );
  }
}
```
