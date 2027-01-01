# E21 · Danışanın ilaç planları

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E16B veya E23 İlaç Planları eylemi.

## Yerleşim
Açık yüzeyli çubukta geri, Deneme ve Yenile. Altında x16 İlaç Planları. Sağ üstte Yeni plan veya Yeni öğün bulunmaz.

## İçerik ve durum
İlk kartta Test plan, “Test · Her gün · 10:00”, “01.01.2026 itibarıyla”. Bitiş varsa başlangıç – bitiş kullan. Talimat doluysa yeni satıra ekle. Kartta işlem satırı yok.

## Kabul
Düzenle, arşivle, alındı veya kaydet işlemi sunulmaz. Boş ve hata görünümleri E20 ile aynıdır.

## Görsel referans

![16_Ilac_Plani](../Visual/16_Ilac_Plani.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
                      );
                    }
                    final day = planDays[row['day']];
                    final details = medication
                        ? [
                            "${row['dosage']} · $day · ${row['period'].toString().substring(0, 5)}",
                            dateLabel(row['start_date']) +
                                (row['end_date'] == null
                                    ? ' itibarıyla'
                                    : ' – ${dateLabel(row['end_date'])}'),
                            if (row['instruction'] != null) row['instruction'],
                          ]
                        : [
                            "$day · ${row['portion']}",
                            if (row['time_range'] != null) row['time_range'],
                            if (row['description'] != null) row['description'],
                            if (row['calories'] != null)
                              "${row['calories']} kcal",
                          ];
                    return Card(
                      child: Column(
                        children: [
                          ListTile(
                            title: Text(
                              row[medication ? 'medication_name' : 'meal_name'],
                            ),
                            subtitle: Text(details.join('\n')),
                          ),
                          if (editable &&
                              row[widget.repository.ownerColumn] ==
                                  widget.repository.clinician)
                            Wrap(
                              children: [
```
