# D01 · Yeni ilaç planı

[Doktor dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki doktor görünümünü gerçek Flutter bileşenleriyle üret. E17 → Yeni plan. _PlanForm satır olmadan açılır.

## Yerleşim
Üstte geri oku ve Deneme. Gövde Form içinde 20 dp paylı ListView. Yüzey açık. x20 y76 “İlaç planı” headlineSmall. 350 dp genişlikte üç alt çizgili alan. İlaç adı, Doz, Açıklama (isteğe bağlı). Alt çizgiler y164, 220 ve 276. Yuvarlak kutu veya fazladan simge ekleme.

## İçerik ve durum
Gün açılır alanı, Saat, Başlangıç, Bitiş tarihi seç sırasını koru. Gün ilk değeri Her gün. Saat sağda 09:00. Başlangıçta yerel tarih. ListTile başlıkları x36. En altta x20 y504, 350 × 40 dp dolgulu Kaydet. Düğme içerikle kayar.

## Kabul
Kaydederken “Kaydediliyor…” ve kapalı düğme. Başarıda E17 yenilenir. Hata “Plan kaydedilemedi. Bağlantıyı ve hasta onayını kontrol edin.”. Değerler korunmalı.

## Görsel referans

![06_Yeni_Plan](../Visual/06_Yeni_Plan.png)

![11_Dolu_Form](../Visual/11_Dolu_Form.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.patient['username'])),
    body: Form(
      key: form,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('İlaç planı', style: Theme.of(context).textTheme.headlineSmall),
          for (final item in {
            'medication_name': 'İlaç adı',
            'dosage': 'Doz',
            'instruction': 'Açıklama (isteğe bağlı)',
          }.entries)
            TextFormField(
              initialValue: values[item.key],
              decoration: InputDecoration(labelText: item.value),
              onChanged: (v) => values[item.key] = v.trim(),
              validator: (v) =>
                  item.key != 'instruction' && (v ?? '').trim().isEmpty
                  ? 'Bu alan gerekli'
                  : null,
            ),
          DropdownButtonFormField<int>(
            initialValue: day,
            decoration: const InputDecoration(labelText: 'Gün'),
            items: [
              for (int i = 0; i < planDays.length; i++)
                DropdownMenuItem(value: i, child: Text(planDays[i])),
            ],
            onChanged: (v) => day = v ?? 0,
          ),
          ListTile(
            title: const Text('Saat'),
            trailing: Text(time),
            onTap: () async {
              final t = await showTimePicker(
                context: context,
                initialTime: TimeOfDay(
                  hour: int.parse(time.substring(0, 2)),
                  minute: int.parse(time.substring(3)),
                ),
              );
              if (t != null && mounted) {
                setState(
                  () => time =
                      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}',
                );
              }
            },
          ),
          ListTile(
            title: const Text('Başlangıç'),
            trailing: Text(dateLabel(start)),
            onTap: () => pick(true),
          ),
          ListTile(
            title: Text(
              end == null ? 'Bitiş tarihi seç' : 'Bitiş: ${dateLabel(end!)}',
            ),
            onTap: () => pick(false),
            trailing: end == null
                ? null
                : IconButton(
                    onPressed: () => setState(() => end = null),
                    icon: const Icon(Icons.clear),
                  ),
          ),
          if (error != null)
            Text(
              error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          FilledButton(
            onPressed: busy ? null : save,
            child: Text(busy ? 'Kaydediliyor…' : 'Kaydet'),
          ),
        ],
      ),
    ),
  );
}
```
