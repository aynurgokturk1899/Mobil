# D07 · Plan arşivlensin mi?

[Diyetisyen dizini](../README.md) · [Ortak görünüm](../Rules/01_Gorunum.md) · [Bileşenler](../Layers/Presentation.md) · [Örnek veriler](../Quality/01_Ornek_Veriler.md)

## Görev
`lib/screens/expert/clinician_patient_page.dart` içindeki diyetisyen görünümünü gerçek Flutter bileşenleriyle üret. E20 Arşivle eylemi. Arkadaki liste yerinde kalır.

## Yerleşim
Ortada Material AlertDialog. 390 dp referansta x55 y328, genişlik 280, yükseklik 188. Arka katmanı karart. “Plan arşivlensin mi?” başlığı, altında seçili ad Kahvaltı.

## İçerik ve durum
Alt sağda Vazgeç metin düğmesi, yanında Arşivle dolgulu düğme. Vazgeç, geri ve dışarı dokunma yazma üretmez.

## Kabul
Onayda UTC archived_at gönder, geçmişi silme. Son aktif kayıt arşivlenince “Aktif plan yok.” görünür.

## Görsel referans

![14_Arsivle](../Visual/14_Arsivle.png)

![22_Arsiv_Sonrasi](../Visual/22_Arsiv_Sonrasi.png)

### Flutter referansı · clinician_patient_page.dart

Aşağıdaki kesitteki değerler ve koşullar bağlayıcıdır. İlgili bileşene uygula.

```dart
  Future<void> archive(RecordData row) async {
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Plan arşivlensin mi?'),
        content: Text(row[medication ? 'medication_name' : 'meal_name']),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Arşivle'),
          ),
        ],
      ),
    );
    if (yes == true && mounted) {
      await submit(
        () => widget.repository.save(id, {
          'archived_at': DateTime.now().toUtc().toIso8601String(),
        }, row['id']),
      );
    }
  }
```
