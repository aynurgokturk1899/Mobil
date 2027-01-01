# E18 · Hastanın yemek planı

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E16B veya E23 Yemek Planı eylemi.

## Yerleşim
Üstte açık yüzey, geri oku, hasta adı ve yenileme. İkinci satırdaki başlık tekil “Yemek Planı”. Sağda ekleme düğmesi bulunmaz.

## İçerik ve durum
Kartta Kahvaltı başlığı, “Her gün · 1 porsiyon”, “07:00 – 09:00”, Test satırı 1 ve Test satırı 2, “350 kcal”. Dolu açıklama satır sonlarını koru. Boş alanlara null yazma.

## Kabul
Ekleme, düzenleme, arşivleme ve tamamlanma kutusu yoktur. Güncelleme yalnız listeyi yeniden çeker. Boş liste ve erişim hatasını ayır.

## Görsel referans

![16_Yemek_Plani](../Visual/16_Yemek_Plani.png)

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
